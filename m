From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] by-name-overlay: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Sun, 08 Mar 2026 12:01:15 +0000
Message-ID: <483445.c4018922717@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445#issuecomment-4018922717
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implemented ratchets for `__structuredAttrs` and `strictsDeps` in https://github.com/NixOS/nixpkgs-vet/pull/203.

I left out `enableParallelBuilding`. We can't be strict with regards to that because that would increase the barrier of entry too much, and I'd rather have reproducible outputs in case the two are in conflict.

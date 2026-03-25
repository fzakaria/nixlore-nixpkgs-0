From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: use structured attributes and support `<pkg>.overrideAttrs`
Date: Wed, 25 Mar 2026 22:55:08 +0000
Message-ID: <434815.c4130353617@nixpkgs.nixlore.dev>
In-Reply-To: <434815@nixpkgs.nixlore.dev>
References: <434815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434815#issuecomment-4130353617
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @philiptaron has landed the depending PR, I'm going to rebase this feature branch today and mark this PR ready for review. There will be only one commit left after rebasing.

As @SFrijters pointed out, `passAsFile` is incompatible with `__structuredAttrs = true`, and we are going to enforce the latter for `buildEnv`, I'll also drop the line `passAsFile = [ "buildCommand" };`.

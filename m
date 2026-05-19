From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frama-c: 31.0 -> 32.1
Date: Tue, 19 May 2026 14:31:04 +0000
Message-ID: <512924.c4488795985@nixpkgs.nixlore.dev>
In-Reply-To: <512924@nixpkgs.nixlore.dev>
References: <512924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512924#issuecomment-4488795985
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > LUncov seems to support Frama-C up to version 31. Should we keep Frama-C 31 around (frama-c_31 ?), wait until upstream fixes it, or patch it here?
> 
> Yes, this is annoying. I don't know if the author of luncov are planning to support the latest frama-c version. Your best chance to get an answer is probably to ask them by email.

I created an issue on the upstream repo, and patched it so it compiles (not tested yet).

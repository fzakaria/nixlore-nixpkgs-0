From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Fri, 01 May 2026 13:26:41 +0000
Message-ID: <498932.c4359489426@nixpkgs.nixlore.dev>
In-Reply-To: <498932@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932#issuecomment-4359489426
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have to look into this later, I don't immediately understand why this breaks eval.
Or I can strip the extra commit for now and get the `structuredAttrs` compatibility fixed.

Eval of `nixos-install-tools` breaks CI but `nix-build -A nixos-install-tools` works for me locally?

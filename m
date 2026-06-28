From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl.tclRequiresCheckHook: refer to tclsh by absolute path
Date: Sun, 28 Jun 2026 18:04:50 +0000
Message-ID: <527901.c4826944097@nixpkgs.nixlore.dev>
In-Reply-To: <527901@nixpkgs.nixlore.dev>
References: <527901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527901#issuecomment-4826944097
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't think of a reason why one would want to do that, but if's actually needed one can always use the `tclRequiresCheckHook` attr of the tcl version they want to use.

This is also how pythonImportsCheckHook works by the way

https://github.com/NixOS/nixpkgs/blob/061964a2fce93e4c5e9264142fb058abd22f2239/pkgs/development/interpreters/python/hooks/default.nix#L338-L343

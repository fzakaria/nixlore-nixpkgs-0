From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: CVE-2026-4176
Date: Mon, 27 Apr 2026 19:24:41 +0000
Message-ID: <514116.c4329819325@nixpkgs.nixlore.dev>
In-Reply-To: <514116@nixpkgs.nixlore.dev>
References: <514116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514116#issuecomment-4329819325
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should already by mitigated by patching in our `zlib`:

https://github.com/NixOS/nixpkgs/blob/06c979048aa21d11fe59950a946e094e2aad68a3/pkgs/development/interpreters/perl/interpreter.nix#L242-L255

(Yes the `INCLUDE/LIB` + `ZLIB_INCLUDE/ZLIB_LIB` is a bit silly, leftover hack from when we had several perls)

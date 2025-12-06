From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: support cross tests in checkPhase
Date: Sat, 06 Dec 2025 10:41:13 +0000
Message-ID: <468007.c3619894164@nixpkgs.nixlore.dev>
In-Reply-To: <468007@nixpkgs.nixlore.dev>
References: <468007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468007#issuecomment-3619894164
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See
> 
> https://github.com/NixOS/nixpkgs/blob/1f1c458c024770576c0efd08b995c4a10549fbe9/pkgs/stdenv/generic/make-derivation.nix#L389

Ah, I remember, yes. So we really need to fix that, eventually.

But as-is, this PR is dead code, right?

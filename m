From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unqlite: rec -> finalAttrs, move to by-name
Date: Wed, 02 Sep 2026 21:40:50 +0000
Message-ID: <558991.rc3918936227@nixpkgs.nixlore.dev>
In-Reply-To: <558991.patch.3d0d76207d79@nixpkgs.nixlore.dev>
References: <558991@nixpkgs.nixlore.dev> <558991.patch.3d0d76207d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558991#discussion_r3918936227
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unqlite/package.nix b/pkgs/by-name/un/unqlite/package.nix
> @@ -39,4 +39,4 @@ stdenv.mkDerivation rec {
>      maintainers = [ ];
>      license = lib.licenses.bsd2;

Maybe set `meta.priority` to `10`?

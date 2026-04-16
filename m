From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parted: 3.6 -> 3.7
Date: Thu, 16 Apr 2026 20:52:11 +0000
Message-ID: <509452.rc3096293473@nixpkgs.nixlore.dev>
In-Reply-To: <509452.patch.d0625f347ee0@nixpkgs.nixlore.dev>
References: <509452@nixpkgs.nixlore.dev> <509452.patch.d0625f347ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509452#discussion_r3096293473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parted/package.nix b/pkgs/by-name/pa/parted/package.nix
> @@ -52,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional (gettext != null) gettext
>    ++ lib.optional (lvm2 != null) lvm2;

fyi: overwriting packages with null is kinda an anti pattern which should be faced out.  I think here we can just entirely drop thos conditions.

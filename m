From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unqlite: rec -> finalAttrs, move to by-name
Date: Wed, 02 Sep 2026 22:01:06 +0000
Message-ID: <558991.rc3919080403@nixpkgs.nixlore.dev>
In-Reply-To: <558991.rc3918936227@nixpkgs.nixlore.dev>
References: <558991@nixpkgs.nixlore.dev> <558991.rc3918936227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558991#discussion_r3919080403
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unqlite/package.nix b/pkgs/by-name/un/unqlite/package.nix
> @@ -39,4 +39,4 @@ stdenv.mkDerivation rec {
>      maintainers = [ ];
>      license = lib.licenses.bsd2;

done. we're not certain it really does anything here since there's nothing we can see that would conflict (at least in nixpkgs with `nix-locate`), but there's no harm in matching the existing behavior.

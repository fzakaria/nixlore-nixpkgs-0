From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photogimp: init at 3.1
Date: Tue, 11 Aug 2026 17:52:12 +0000
Message-ID: <551111.rc3760403625@nixpkgs.nixlore.dev>
In-Reply-To: <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
References: <551111@nixpkgs.nixlore.dev> <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551111#discussion_r3760403625
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photogimp/package.nix b/pkgs/by-name/ph/photogimp/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    hash = "sha256-524lsDRmahWXXP9/cfk2ia+7K6xNFTdoYXO8UUsLP/o=";
> +  };
> +  nativeBuildInputs = [
> +    makeWrapper
> +    copyDesktopItems
> +  ];
> +  buildInputs = [
> +    gimp

Is Gimp a true build input (i.e. it needs to be linked against in some way) or is it just needed as it's used in postPatch and installPhase?

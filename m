From: "Yonnix" <Yonnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photogimp: init at 3.1
Date: Wed, 12 Aug 2026 16:53:41 +0000
Message-ID: <551111.rc3768506884@nixpkgs.nixlore.dev>
In-Reply-To: <551111.rc3760403625@nixpkgs.nixlore.dev>
References: <551111@nixpkgs.nixlore.dev> <551111.rc3760403625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551111#discussion_r3768506884
X-GitHub-Login: Yonnix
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

No GIMP is not a true build input because PhotoGIMP is a non-compiled package used as a wrapper.

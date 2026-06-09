From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xr-chaperone: init at 0-unstable-2026-05-20
Date: Tue, 09 Jun 2026 22:42:37 +0000
Message-ID: <513111.rc3384296427@nixpkgs.nixlore.dev>
In-Reply-To: <513111.rc3383898808@nixpkgs.nixlore.dev>
References: <513111@nixpkgs.nixlore.dev> <513111.rc3383898808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513111#discussion_r3384296427
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xr-chaperone/package.nix b/pkgs/by-name/xr/xr-chaperone/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-9uEosKwKGNruwxp/uslXj0WAFowY4Tu2CikWa2JiOf4=";
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    cmake
> +    git

Good to know, thanks!

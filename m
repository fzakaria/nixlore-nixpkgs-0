From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: init at 1.7.0
Date: Thu, 20 Nov 2025 15:01:24 +0000
Message-ID: <462564.rc2546425023@nixpkgs.nixlore.dev>
In-Reply-To: <462564.rc2546081547@nixpkgs.nixlore.dev>
References: <462564@nixpkgs.nixlore.dev> <462564.rc2546081547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462564#discussion_r2546425023
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  '';
> +
> +  ldflags = [
> +    "-X github.com/autobrr/qui/internal/buildinfo.Version=${finalAttrs.version}"
> +    "-X main.PolarOrgID="
> +  ];
> +
> +  nativeInstallCheckInputs = [

done!

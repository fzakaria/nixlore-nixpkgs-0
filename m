From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Tue, 04 Nov 2025 21:45:56 +0000
Message-ID: <457950.rc2492131958@nixpkgs.nixlore.dev>
In-Reply-To: <457950.patch.2ff05e71b2a3@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev> <457950.patch.2ff05e71b2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#discussion_r2492131958
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headson/package.nix b/pkgs/by-name/he/headson/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +        "sha256-OgGoRM28PPCf0QfeHoUJaaHRFFXHL8ey2Xvf+qCRs6o="
> +      else
> +        "sha256-Xu+QZivY7/ycvpc0tJqE1Y4j++cf82R31jxjSlzOf5U=";
> +  };
> +
> +  cargoHash = "sha256-8jSB1Mnnb7ss3Mt30DOXoz1XO3+owC5AOggR8GDIQbk=";
> +
> +  #doCheck = !stdenvNoCC.isDarwin; # https://github.com/kantord/headson/issues/142

```suggestion
```

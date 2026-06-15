From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vazir-fonts: rename to vazirmatn and use installFonts hook
Date: Mon, 15 Jun 2026 15:48:37 +0000
Message-ID: <531957.rc3414770977@nixpkgs.nixlore.dev>
In-Reply-To: <531957.patch.f40fc1dd1c9c@nixpkgs.nixlore.dev>
References: <531957@nixpkgs.nixlore.dev> <531957.patch.f40fc1dd1c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531957#discussion_r3414770977
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vazirmatn/package.nix b/pkgs/by-name/va/vazirmatn/package.nix
> @@ -2,34 +2,36 @@
> [...]
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-C1UtfrRFzz0uv/hj8e7huXe4sNd5h7ozVhirWEAyXGg=";
>    };
> -
> +  __structuredAttrs = true;
> +  strictDeps = true;
>    dontBuild = true;
> +  dontInstallWebfonts = true;

why no webfonts?

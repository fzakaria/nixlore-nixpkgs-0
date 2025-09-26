From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Fri, 26 Sep 2025 09:23:38 +0000
Message-ID: <445935.rc2381591444@nixpkgs.nixlore.dev>
In-Reply-To: <445935.patch.a60f412cc6d8@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev> <445935.patch.a60f412cc6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#discussion_r2381591444
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdscript-formatter/package.nix b/pkgs/by-name/gd/gdscript-formatter/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "GDQuest";
> +    repo = "GDScript-formatter";
> +    tag = version;
> +    hash = "sha256-2xbsQUt5jfWEvhOix+WEK9rP7tb2DZ0BX35YqPpdyuc=";
> +  };
> +
> +  cargoHash = "sha256-RqNgPEP/phhobwAl8a3sm5iaiwdTpwdJ8NtnzJPd6uQ=";

Not sure why the deps conflict on Darwin and I don't own a machine to test directly, but this could potentially be caused by the sandbox or [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha).

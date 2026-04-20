From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwin-script-geometry-change: init at 1.5.0
Date: Mon, 20 Apr 2026 09:30:54 +0000
Message-ID: <505637.rc3109631628@nixpkgs.nixlore.dev>
In-Reply-To: <505637.patch.2614d7e1dad3@nixpkgs.nixlore.dev>
References: <505637@nixpkgs.nixlore.dev> <505637.patch.2614d7e1dad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505637#discussion_r3109631628
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kw/kwin-script-geometry-change/package.nix b/pkgs/by-name/kw/kwin-script-geometry-change/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "kwin-effect-geometry-change";
> +  version = "1.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "peterfajdiga";
> +    repo = "kwin4_effect_geometry_change";
> +    tag = "v${lib.versions.majorMinor finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

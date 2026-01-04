From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slinktool: init at 4.5.0
Date: Sun, 04 Jan 2026 09:13:58 +0000
Message-ID: <476795.rc2659523868@nixpkgs.nixlore.dev>
In-Reply-To: <476795.patch.262fd5ca58e7@nixpkgs.nixlore.dev>
References: <476795@nixpkgs.nixlore.dev> <476795.patch.262fd5ca58e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476795#discussion_r2659523868
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slinktool/package.nix b/pkgs/by-name/sl/slinktool/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "slinktool";
> +  version = "4.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "EarthScope";
> +    repo = "slinktool";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-4UUvjlSqtBTiO200pb4FEFXEvUAmA4OlegrgF4wZII4=";

```suggestion
    hash = "sha256-4UUvjlSqtBTiO200pb4FEFXEvUAmA4OlegrgF4wZII4=";
```

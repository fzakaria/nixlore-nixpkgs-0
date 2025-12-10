From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyspray: init at 1.0-rc11
Date: Wed, 10 Dec 2025 23:38:28 +0000
Message-ID: <467777.rc2608578898@nixpkgs.nixlore.dev>
In-Reply-To: <467777.patch.67b548ba14b2@nixpkgs.nixlore.dev>
References: <467777@nixpkgs.nixlore.dev> <467777.patch.67b548ba14b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467777#discussion_r2608578898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyspray/package.nix b/pkgs/by-name/fl/flyspray/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  postInstall = ''
> +    DIR="$out/share/php/${finalAttrs.pname}"
> +    mkdir -p "$DIR"
> +    cp -Tr "$src" "$DIR"
> +  '';
> +
> +  meta = {
> +    description = "lightweight, web-based bug tracking system written in PHP for assisting with software development and project managements";

```suggestion
    description = "Lightweight, web-based bug tracking system written in PHP for assisting with software development and project managements";
```

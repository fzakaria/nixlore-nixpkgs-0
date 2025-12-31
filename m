From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apidog: init at 2.7.51
Date: Wed, 31 Dec 2025 17:18:59 +0000
Message-ID: <466083.rc2655684473@nixpkgs.nixlore.dev>
In-Reply-To: <466083.patch.96d0fdcf5710@nixpkgs.nixlore.dev>
References: <466083@nixpkgs.nixlore.dev> <466083.patch.96d0fdcf5710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466083#discussion_r2655684473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  appimageContents = appimageTools.extract {
> +    inherit pname version src;
> +  };
> +
> +  desktopItem = makeDesktopItem {
> +    name = pname;

```suggestion
    name = "apidog";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-control: init at 0.5.2
Date: Thu, 26 Mar 2026 21:57:55 +0000
Message-ID: <499988.rc2997879009@nixpkgs.nixlore.dev>
In-Reply-To: <499988.patch.36f1458f9ba2@nixpkgs.nixlore.dev>
References: <499988@nixpkgs.nixlore.dev> <499988.patch.36f1458f9ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499988#discussion_r2997879009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-control/package.nix b/pkgs/by-name/fr/framework-control/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "framework-control";
> +      desktopName = "Framework Control";
> +      comment = "Lightweight control surface for Framework laptops";
> +      exec = "xdg-open http://127.0.0.1:${port}";

```suggestion
      exec = "xdg-open http://127.0.0.1:${toString port}";
```

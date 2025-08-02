From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpeek: init at 0.2.3.1
Date: Sat, 02 Aug 2025 05:51:32 +0000
Message-ID: <430214.rc2249134433@nixpkgs.nixlore.dev>
In-Reply-To: <430214.patch.7cae352fd664@nixpkgs.nixlore.dev>
References: <430214@nixpkgs.nixlore.dev> <430214.patch.7cae352fd664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430214#discussion_r2249134433
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netpeek/package.nix b/pkgs/by-name/ne/netpeek/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    pygobject3
> +  ];
> +
> +  meta = {
> +    description = "Mordern network scanner for GNOME";

```suggestion
    description = "Modern network scanner for GNOME";
```
missed a typo

From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Wed, 14 Jan 2026 02:42:05 +0000
Message-ID: <478865.rc2688735085@nixpkgs.nixlore.dev>
In-Reply-To: <478865.patch.c73a67fbd468@nixpkgs.nixlore.dev>
References: <478865@nixpkgs.nixlore.dev> <478865.patch.c73a67fbd468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478865#discussion_r2688735085
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twinejs/package.nix b/pkgs/by-name/tw/twinejs/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  desktopItem = makeDesktopItem {
> +    inherit comment;
> +    name = "twinejs";
> +    desktopName = "Twine";
> +    icon = "twinejs";
> +    exec = "twinejs %u";
> +    terminal = false;
> +  };

```suggestion
  desktopItems = [
    (makeDesktopItem {
      inherit comment;
      name = "twinejs";
      desktopName = "Twine";
      icon = "twinejs";
      exec = "twinejs %u";
      terminal = false;
    })
  ];
```

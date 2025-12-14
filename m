From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-desktop: build from source, update
Date: Sun, 14 Dec 2025 00:32:23 +0000
Message-ID: <469399.rc2616615742@nixpkgs.nixlore.dev>
In-Reply-To: <469399.patch.25f82719d3a0@nixpkgs.nixlore.dev>
References: <469399@nixpkgs.nixlore.dev> <469399.patch.25f82719d3a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469399#discussion_r2616615742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
> @@ -1,104 +1,148 @@
> [...]
> +        "InstantMessaging"
> +      ];
> +      name = pname;
> +      desktopName = "Rocket.Chat";
> +      genericName = "Rocket.Chat";
> +      comment = "Official Desktop Client for Rocket.Chat";
> +      icon = pname;
> +      exec = meta.mainProgram;

```suggestion
      name = "rocketchat-desktop";
      desktopName = "Rocket.Chat";
      genericName = "Rocket.Chat";
      comment = "Official Desktop Client for Rocket.Chat";
      icon = "rocketchat-desktop";
      exec = "rocketchat-desktop";
```

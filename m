From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_37: remove, electron_37-bin: mark as insecure
Date: Sun, 01 Feb 2026 18:50:07 +0000
Message-ID: <485007.rc2751810186@nixpkgs.nixlore.dev>
In-Reply-To: <485007.patch.a5e221693999@nixpkgs.nixlore.dev>
References: <485007@nixpkgs.nixlore.dev> <485007.patch.a5e221693999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485007#discussion_r2751810186
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -593,6 +593,8 @@ mapAliases {
>    electron-chromedriver_35 = throw "electron-chromedriver_35 has been removed in favor of newer versions"; # Added 2025-11-10
>    electron_35 = throw "electron_35 has been removed in favor of newer versions"; # Added 2025-11-06
>    electron_35-bin = throw "electron_35-bin has been removed in favor of newer versions"; # Added 2025-11-06
> +  electron_36 = throw "electron_36 has been removed in favor of newer versions"; # Added 2026-01-29
> +  electron_36-bin = throw "electron_36-bin has been removed in favor of newer versions"; # Added 2026-01-29

This is missing the `throw` for `electron-chromedriver_36`

```suggestion
  electron-chromedriver_36 = throw "electron-chromedriver_36 has been removed in favor of newer versions"; # Added 2026-01-29
  electron_36 = throw "electron_36 has been removed in favor of newer versions"; # Added 2026-01-29
  electron_36-bin = throw "electron_36-bin has been removed in favor of newer versions"; # Added 2026-01-29
```

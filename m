From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Sun, 19 Jul 2026 23:56:28 +0000
Message-ID: <543561.rc3611601324@nixpkgs.nixlore.dev>
In-Reply-To: <543561.patch.4e626fe7e5fb@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.patch.4e626fe7e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3611601324
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -7,45 +7,67 @@
> [...]
>    "battery-time@eetumos.github.com" = "battery-time-3";
>    "batterytime@typeof.pw" = "battery-time-2";
>    "batime@martin.zurowietz.de" = "battery-time";
>  
> -  "nepali-date@biplab" = "nepali-calendar";
> -  "nepali-calendar-gs-extension@subashghimire.info.np" = "nepali-calendar-2";
> +  "clipboard-history@Diyar1877" = "clipboard-history";
> +  "clipboard-history@alexsaveau.dev" = "clipboard-history-2";

```suggestion
  "clipboard-history@Diyar1877" = "clipboard-history-2";
  "clipboard-history@alexsaveau.dev" = "clipboard-history";
```

`clipboard-history@alexsaveau.dev` had this attr name before, so it should probably get to keep it. Otherwise consumers of this attr would suddenly be using a different extension.

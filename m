From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: update for 2026-11-10
Date: Wed, 11 Nov 2026 09:18:47 +0000
Message-ID: <586546.rc4536064447@nixpkgs.nixlore.dev>
In-Reply-To: <586546.patch.93e163d495a0@nixpkgs.nixlore.dev>
References: <586546@nixpkgs.nixlore.dev> <586546.patch.93e163d495a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586546#discussion_r4536064447
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -29,6 +30,9 @@
>    "InternetSpeedMeter@alshakib.dev" = "internet-speed-meter";
>    "speed-meter@mojahid.lunecode.com" = "internet-speed-meter-2";
>  
> +  "lid-switch@dhyandevp" = "lid-switch";
> +  "lid-switch@dutaahmad" = "lid-switch-2";

```suggestion
  "lid-switch@dutaahmad" = "lid-switch";
  "lid-switch@dhyandevp" = "lid-switch-2";
```

Existing extensions should keep their alias.

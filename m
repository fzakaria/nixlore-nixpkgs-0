From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: update for 2026-11-10
Date: Wed, 11 Nov 2026 09:19:10 +0000
Message-ID: <586546.rc4536067970@nixpkgs.nixlore.dev>
In-Reply-To: <586546.patch.93e163d495a0@nixpkgs.nixlore.dev>
References: <586546@nixpkgs.nixlore.dev> <586546.patch.93e163d495a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586546#discussion_r4536067970
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -42,6 +46,9 @@
>    "nightlighttoggle@sam" = "night-light-toggle-2";
>    "night-light-toggle@shivamksharma.github.io" = "night-light-toggle-3";
>  
> +  "overview-background@github.com.sunnyyangyangyang" = "overview-background";
> +  "overviewbackground@github.com.orbitcorrection" = "overview-background-2";

```suggestion
  "overviewbackground@github.com.orbitcorrection" = "overview-background";
  "overview-background@github.com.sunnyyangyangyang" = "overview-background-2";
```

Same here.

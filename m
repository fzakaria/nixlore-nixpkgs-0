From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 19:16:19 +0000
Message-ID: <543561.rc3616909557@nixpkgs.nixlore.dev>
In-Reply-To: <543561.rc3616772454@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.rc3616772454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3616909557
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch
> @@ -1,30 +1,113 @@
> -diff --git a/extension.js b/extension.js

I tried adding it to only `extension.js`, but continued getting errors, at least in `nixosTests.gnome-extensions`

edit: I also tried with https://gist.github.com/nekowinston/98d22929f72c925234fe614fa1ed1cbe, but still no luck, complains about missing GTop:
```
machine # [   45.999337] .gnome-shell-wr[895]: Extension system-monitor-next@paradoxxx.zero.gmail.com: Error: Requiring GTop, version none: Typelib file for namespace 'GTop' (any version) not found
machine #
machine # Stack trace:
machine #   require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
machine #   @gi://GTop:3:25
machine #   @resource:///org/gnome/shell/ui/init.js:20:20
```

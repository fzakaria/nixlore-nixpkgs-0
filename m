From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: auto-update
Date: Fri, 17 Jul 2026 19:47:02 +0000
Message-ID: <531963.c5006920871@nixpkgs.nixlore.dev>
In-Reply-To: <531963@nixpkgs.nixlore.dev>
References: <531963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531963#issuecomment-5006920871
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnomeExtensions.user-themes-x` seems broken:
```
The settings of extension user-theme-x@tuberry.github.io had an error:
Error: Requiring Gly, version none: Typelib file for namespace 'Gly' (any version) not found

Stack trace:
  require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
  @gi://Gly:3:25
  _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:264:34  
```

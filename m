From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 30 Jan 2026 14:52:13 +0000
Message-ID: <483099.r3728782444@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#pullrequestreview-3728782444
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you able to run the file chooser (`add attachment > file` for instance) ?
I am not able to run it with wrapGAppsHook4, but it works with the gtk3 hook.

```
(Zotero:57950): GLib-GIO-ERROR **: 15:48:09.289: Settings schema 'org.gtk.Settings.FileChooser' is not installed
/nix/store/czfr8p16l14mmppjfdf53bi6yr2gywkm-zotero-8.0.1/bin/.zotero-wrapped: line 20: 57950 Trace/breakpoint trap      (core dumped) "$CALLDIR/zotero-bin" -app "$CALLDIR/app/application.ini" "$@"
```

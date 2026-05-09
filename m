From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Sat, 09 May 2026 23:12:11 +0000
Message-ID: <504660.c4413921065@nixpkgs.nixlore.dev>
In-Reply-To: <504660@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#issuecomment-4413921065
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get
```
$ result/bin/scantpaper
No translations for 'scantpaper' in /nix/store/c9grzvakwm967vhnrz5k4rn06ijdkx9b-scantpaper-3.0.6/lib/python3.13/site-packages/scantpaper/../locale
No translations for 'scantpaper' in /usr/share/locale
No translations for 'scantpaper' in /usr/local/share/locale
No translations found for 'scantpaper'; falling back to untranslated strings
Traceback (most recent call last):
  File "/nix/store/c9grzvakwm967vhnrz5k4rn06ijdkx9b-scantpaper-3.0.6/bin/.scantpaper-wrapped", line 6, in <module>
    from scantpaper.app import main
  File "/nix/store/c9grzvakwm967vhnrz5k4rn06ijdkx9b-scantpaper-3.0.6/lib/python3.13/site-packages/scantpaper/app.py", line 90, in <module>
    from app_window import ApplicationWindow
  File "/nix/store/c9grzvakwm967vhnrz5k4rn06ijdkx9b-scantpaper-3.0.6/lib/python3.13/site-packages/scantpaper/app_window.py", line 13, in <module>
    from dialog import MultipleMessage
  File "/nix/store/c9grzvakwm967vhnrz5k4rn06ijdkx9b-scantpaper-3.0.6/lib/python3.13/site-packages/scantpaper/dialog/__init__.py", line 4, in <module>
    from pagerange import PageRange
  File "/nix/store/c9grzvakwm967vhnrz5k4rn06ijdkx9b-scantpaper-3.0.6/lib/python3.13/site-packages/scantpaper/pagerange.py", line 6, in <module>
    gi.require_version("Gtk", "3.0")
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/p089131d2c1g1xwzmn4fhibaf72j78pm-python3.13-pygobject-3.54.5/lib/python3.13/site-packages/gi/__init__.py", line 135, in require_version
    raise ValueError(f"Namespace {namespace} not available for version {version}")
ValueError: Namespace Gtk not available for version 3.0
```
but have been experiencing the same for a different package i'm trying to package. could it be because i run nixos 25.11 and not unstable on this box?

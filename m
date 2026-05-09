From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sat, 09 May 2026 15:23:08 +0000
Message-ID: <486412.c4412859166@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-4412859166
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and runs but the UI is seriously glitched out:
https://github.com/user-attachments/assets/17ed6151-c096-4fb9-8399-d51852326a88

none of the buttons work and I cannot type into the search box.

terminal output:
```
Gtk-Message: 16:21:19.960: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libwindow-decorations-gtk-module.so: undefined symbol: gtk_module_display_init
Overriding existing handler for signal 10. Set JSC_SIGNAL_FOR_GC if you want WebKit to use a different signal
Warning: failed to refresh Tidal API list from gist: tidal api gist returned no valid urls
Failed to prime Tidal API list: tidal api cache is empty
GStreamer element appsink not found. Please install it.
```

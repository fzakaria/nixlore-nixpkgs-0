From: "sskver" <sskver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid-helper: {0.2.7 -> 0.2.9, bump to fuse3}
Date: Wed, 24 Jun 2026 20:05:48 +0000
Message-ID: <528340.c4793178854@nixpkgs.nixlore.dev>
In-Reply-To: <528340@nixpkgs.nixlore.dev>
References: <528340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528340#issuecomment-4793178854
X-GitHub-Login: sskver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  File "/nix/store/21dyfyganpxkdlz0mhvya611cc8mhdfj-waydroid-helper-0.2.9/share/waydroid-helper/waydroid_helper/main.py", line 83, in do_activate
    from .window import WaydroidHelperWindow
  File "/nix/store/21dyfyganpxkdlz0mhvya611cc8mhdfj-waydroid-helper-0.2.9/share/waydroid-helper/waydroid_helper/window.py", line 21, in <module>
    from .general_page import GeneralPage
  File "/nix/store/21dyfyganpxkdlz0mhvya611cc8mhdfj-waydroid-helper-0.2.9/share/waydroid-helper/waydroid_helper/general_page.py", line 20, in <module>
    from waydroid_helper.instance_detail_page import InstanceDetailPage
  File "/nix/store/21dyfyganpxkdlz0mhvya611cc8mhdfj-waydroid-helper-0.2.9/share/waydroid-helper/waydroid_helper/instance_detail_page.py", line 37, in <module>
    from waydroid_helper.scripts_page import ScriptsPage
  File "/nix/store/21dyfyganpxkdlz0mhvya611cc8mhdfj-waydroid-helper-0.2.9/share/waydroid-helper/waydroid_helper/scripts_page.py", line 19, in <module>
    gi.require_version("Vte", "3.91")
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/gvv5gqpx1yk6frz47caf3a7wiya5qh3s-python3.13-pygobject-3.56.2/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Vte not available
Application is shutting down...
Found 1 active child processes, cleaning up...
Terminate process: LogListener (PID: 580701)
Cleanup resources completed
```
seems to have generated the same issue as: https://github.com/NixOS/nixpkgs/pull/457360#issuecomment-3695614834

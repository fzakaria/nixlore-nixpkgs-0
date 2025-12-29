From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid-helper: 0.2.7 -> 0.2.9
Date: Mon, 29 Dec 2025 06:55:04 +0000
Message-ID: <457360.c3695614834@nixpkgs.nixlore.dev>
In-Reply-To: <457360@nixpkgs.nixlore.dev>
References: <457360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457360#issuecomment-3695614834
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-457360]$ ./results/waydroid-helper-x86_64-linux/bin/waydroid-helper 
Traceback (most recent call last):
  File "/nix/store/xgvyipy9pgpb2lhxhwac090ll1k72b2v-waydroid-helper-0.2.9/share/waydroid-helper/waydroid_helper/main.py", line 83, in do_activate
    from .window import WaydroidHelperWindow
  File "/nix/store/xgvyipy9pgpb2lhxhwac090ll1k72b2v-waydroid-helper-0.2.9/share/waydroid-helper/waydroid_helper/window.py", line 21, in <module>
    from .general_page import GeneralPage
  File "/nix/store/xgvyipy9pgpb2lhxhwac090ll1k72b2v-waydroid-helper-0.2.9/share/waydroid-helper/waydroid_helper/general_page.py", line 20, in <module>
    from waydroid_helper.instance_detail_page import InstanceDetailPage
  File "/nix/store/xgvyipy9pgpb2lhxhwac090ll1k72b2v-waydroid-helper-0.2.9/share/waydroid-helper/waydroid_helper/instance_detail_page.py", line 37, in <module>
    from waydroid_helper.scripts_page import ScriptsPage
  File "/nix/store/xgvyipy9pgpb2lhxhwac090ll1k72b2v-waydroid-helper-0.2.9/share/waydroid-helper/waydroid_helper/scripts_page.py", line 19, in <module>
    gi.require_version("Vte", "3.91")
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/rj71lkrpvx1da83if21xvrg6379gry4c-python3.13-pygobject-3.54.5/lib/python3.13/site-packages/gi/__init__.py", line 132, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Vte not available
Application is shutting down...
Found 1 active child processes, cleaning up...
Terminate process: LogListener (PID: 16572)
Cleanup resources completed
```

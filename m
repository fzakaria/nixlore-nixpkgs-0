From: "mhkarimi1383" <mhkarimi1383@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: woeusb-ng: not starting
Date: Mon, 24 Nov 2025 13:28:32 +0000
Message-ID: <458524.c3570797825@nixpkgs.nixlore.dev>
In-Reply-To: <458524@nixpkgs.nixlore.dev>
References: <458524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458524#issuecomment-3570797825
X-GitHub-Login: mhkarimi1383
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey

Looks like error has changed...
```
sudo woeusbgui 
[sudo] Swipe your finger across the fingerprint reader
[sudo error] Failed to match fingerprint
[sudo] Swipe your finger across the fingerprint reader
Authorization required, but no authorization protocol specified

Traceback (most recent call last):
  File "/nix/store/6fp99vgr8cpgb7vl766az0d45q13ac72-woeusb-ng-0.2.12/bin/.woeusbgui-wrapped", line 34, in <module>
    import WoeUSB.gui
  File "/nix/store/6fp99vgr8cpgb7vl766az0d45q13ac72-woeusb-ng-0.2.12/lib/python3.13/site-packages/WoeUSB/gui.py", line 17, in <module>
    app = wx.App()
  File "/nix/store/lkl7w8dxsv5bplbsvq9r43ccc9wbavyv-python3.13-wxpython-4.2.3/lib/python3.13/site-packages/wx/core.py", line 2189, in __init__
    raise SystemExit(msg)
SystemExit: Unable to access the X Display, is $DISPLAY set properly?

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/6fp99vgr8cpgb7vl766az0d45q13ac72-woeusb-ng-0.2.12/bin/.woeusbgui-wrapped", line 39, in <module>
    WoeUSB.utils.update_policy_to_allow_for_running_gui_as_root(__file__)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/6fp99vgr8cpgb7vl766az0d45q13ac72-woeusb-ng-0.2.12/lib/python3.13/site-packages/WoeUSB/utils.py", line 385, in update_policy_to_allow_for_running_gui_as_root
    with open("/nix/store/6fp99vgr8cpgb7vl766az0d45q13ac72-woeusb-ng-0.2.12/share/polkit-1/actions/com.github.woeusb.woeusb-ng.policy", "w") as file:
         ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/6fp99vgr8cpgb7vl766az0d45q13ac72-woeusb-ng-0.2.12/share/polkit-1/actions/com.github.woeusb.woeusb-ng.policy'
```

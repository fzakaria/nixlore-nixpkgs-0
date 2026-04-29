From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewaita: 1.1.1 -> 1.1.7
Date: Wed, 29 Apr 2026 22:14:54 +0000
Message-ID: <511718.r4201112641@nixpkgs.nixlore.dev>
In-Reply-To: <511718@nixpkgs.nixlore.dev>
References: <511718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511718#pullrequestreview-4201112641
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

seems like pyciede2000 needs to be added to python deps:
```
Traceback (most recent call last):
  File "/nix/store/n91wqb52z22v1yzm883n0pghnnlqdlc2-rewaita-1.1.2/bin/.rewaita-wrapped", line 47, in <module>
    from rewaita import main
  File "/nix/store/n91wqb52z22v1yzm883n0pghnnlqdlc2-rewaita-1.1.2/share/rewaita/rewaita/main.py", line 27, in <module>
    from .utils import Preferences
  File "/nix/store/n91wqb52z22v1yzm883n0pghnnlqdlc2-rewaita-1.1.2/share/rewaita/rewaita/utils.py", line 22, in <module>
    from .image_modifier import hex_to_rgb, find_closest_color
  File "/nix/store/n91wqb52z22v1yzm883n0pghnnlqdlc2-rewaita-1.1.2/share/rewaita/rewaita/image_modifier.py", line 22, in <module>
    from pyciede2000 import ciede2000
ModuleNotFoundError: No module named 'pyciede2000'
```

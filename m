From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewaita: 1.0.8 -> 1.1.0
Date: Wed, 24 Dec 2025 03:16:33 +0000
Message-ID: <473651.c3688525186@nixpkgs.nixlore.dev>
In-Reply-To: <473651@nixpkgs.nixlore.dev>
References: <473651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473651#issuecomment-3688525186
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=> /nix/store/q094ba7qa294k28p0vg8fprs0gfh43l9-rewaita-1.1.0/bin/rewaita
Traceback (most recent call last):
  File "/nix/store/q094ba7qa294k28p0vg8fprs0gfh43l9-rewaita-1.1.0/bin/.rewaita-wrapped", line 47, in <module>
    from rewaita import main
  File "/nix/store/q094ba7qa294k28p0vg8fprs0gfh43l9-rewaita-1.1.0/share/rewaita/rewaita/main.py", line 27, in <module>
    from .window import RewaitaWindow
  File "/nix/store/q094ba7qa294k28p0vg8fprs0gfh43l9-rewaita-1.1.0/share/rewaita/rewaita/window.py", line 24, in <module>
    from .utils import parse_gtk_theme, set_to_default, delete_items, set_gtk3_theme, get_accent_color, add_css_provider
  File "/nix/store/q094ba7qa294k28p0vg8fprs0gfh43l9-rewaita-1.1.0/share/rewaita/rewaita/utils.py", line 23, in <module>
    from .image_modifier import hex_to_rgb, ciede2000
  File "/nix/store/q094ba7qa294k28p0vg8fprs0gfh43l9-rewaita-1.1.0/share/rewaita/rewaita/image_modifier.py", line 20, in <module>
    from PIL import Image
ModuleNotFoundError: No module named 'PIL'
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libusb-package: hardcode library path
Date: Wed, 18 Mar 2026 16:28:40 +0000
Message-ID: <500849.rc2954715127@nixpkgs.nixlore.dev>
In-Reply-To: <500849.patch.c7e54cd02805@nixpkgs.nixlore.dev>
References: <500849@nixpkgs.nixlore.dev> <500849.patch.c7e54cd02805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500849#discussion_r2954715127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libusb-package/hardcode-libusb1-path.patch b/pkgs/development/python-modules/libusb-package/hardcode-libusb1-path.patch
> @@ -0,0 +1,48 @@
> [...]
> ++from pathlib import Path
> + from typing import (Any, Optional, TYPE_CHECKING)
> + 
> +-import importlib_resources
> +-
> + from ._version import version as __version__
> + 
> + if TYPE_CHECKING:

> WDYM?

That we remove those lines, but removing that extra dep is maybe worth it. No strong feelings from my side either way.

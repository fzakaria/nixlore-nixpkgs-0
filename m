From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Fri, 10 Apr 2026 13:25:23 +0000
Message-ID: <508608.rc3064534702@nixpkgs.nixlore.dev>
In-Reply-To: <508608.r4089929694@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.r4089929694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3064534702
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nixos-subids-import-legacy.py b/nixos/modules/config/nixos-subids-import-legacy.py
> @@ -0,0 +1,66 @@
> [...]
> +
> +import json
> +import sys
> +from pathlib import Path
> +
> +LEGACY_MAP = Path("/var/lib/nixos/auto-subuid-map")
> +STATE = Path("/var/lib/nixos-subids")
> +SENTINEL = STATE / ".legacy-imported"

nit/curious: Why make the sentinel a hidden file?

From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosqlite: 0.21.0 -> 0.22.1
Date: Thu, 05 Nov 2026 14:45:23 +0000
Message-ID: <582921.c6660901806@nixpkgs.nixlore.dev>
In-Reply-To: <582921@nixpkgs.nixlore.dev>
References: <582921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582921#issuecomment-6660901806
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked where the bump would come from and couldn't find it: `aiosqlite` is not in `requirements.txt` or `requirements_all.txt` for 2026.9.4, 2026.10.4 or 2026.11.0. The only mention left in the 2026.11.0 tree is `aiosqlite` in zha's `loggers` list. `update-component-packages.py` builds `component-packages.nix` from those requirement files, so the HA bump won't reach `pkgs/development/python-modules/aiosqlite` (last touch: 0.20.0 -> 0.21.0, 2025-03).

`hassette` needs >= 0.22.1 for `Connection.stop()`. Reopen this, or would you rather see it in a batch python update?

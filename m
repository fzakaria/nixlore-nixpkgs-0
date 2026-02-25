From: "bertbesser" <bertbesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/keyd: command(chvt 2) doesn't work
Date: Wed, 25 Feb 2026 20:36:40 +0000
Message-ID: <479962.c3961906352@nixpkgs.nixlore.dev>
In-Reply-To: <479962@nixpkgs.nixlore.dev>
References: <479962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479962#issuecomment-3961906352
X-GitHub-Login: bertbesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I experience the same. My nixpkgs version:
```bash
~> nix-instantiate --eval --expr "(import <nixpkgs> {}).lib.version"
"26.05pre-git"
~>
```
Found [this past issue](https://github.com/rvaiya/keyd/issues/243) (which was not resolved), but:
Author suggests to try `sudo systemctl stop keyd && sudo KEYD_DEBUG=1 keyd`, in which case the `command(...)` _does_ work for me.

Upstream issue?

From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Error: Command "--ozone-platform=wayland" not found
Date: Mon, 02 Mar 2026 09:16:03 +0000
Message-ID: <489339.c3983108662@nixpkgs.nixlore.dev>
In-Reply-To: <489339@nixpkgs.nixlore.dev>
References: <489339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489339#issuecomment-3983108662
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was unable to reproduce this when testing #487401 and would appreciate someone to help me out there since i don't have much time to look into this
i opened a shell with obsidian 1.12.4 using the following command:
```sh
NIXPKGS_ALLOW_UNFREE=1 nix shell "github:ddogfoodd/nixpkgs/update-obsidian#obsidian" --impure
```
i set `NIXOS_OZONE_WL` to 1 and had no issues using `obsidian version`.

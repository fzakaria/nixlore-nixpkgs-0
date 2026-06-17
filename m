From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Proxmox-LXC container fails to activate
Date: Wed, 17 Jun 2026 19:13:04 +0000
Message-ID: <529888.c4734284139@nixpkgs.nixlore.dev>
In-Reply-To: <529888@nixpkgs.nixlore.dev>
References: <529888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529888#issuecomment-4734284139
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All those files are empty. My last system configuration used nixpkgs rev 73c703c22422b8951895a960959dbbaca7296492, and if i build that one then e.g. `/etc/pam.d/login` has contents.

specific examples:
```sh
nix build github:Sciencentistguy/nixfiles/458ac2e#nixosConfigurations.hercules.config.system.build.toplevel
# result/etc/pam.d/login has contents
```
whereas
```sh
nix build github:Sciencentistguy/nixfiles/9289cb1#nixosConfigurations.hercules.config.system.build.toplevel
# result/etc/pam.d/login has no contents
```

I have tried to bisect nixpkgs, but I can't get it working properly unfortunately.

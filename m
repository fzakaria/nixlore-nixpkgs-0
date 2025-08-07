From: "michaelhthomas" <michaelhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Thu, 07 Aug 2025 22:53:01 +0000
Message-ID: <431811.c3166066148@nixpkgs.nixlore.dev>
In-Reply-To: <431811@nixpkgs.nixlore.dev>
References: <431811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431811#issuecomment-3166066148
X-GitHub-Login: michaelhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my system info. If it's at all relevant, I am using the package from unstable but am running 25.05

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/michael/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/michael/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/michael/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/michael/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mz43kd8vik2bb13kmcjgmg2mj3n7bhic-lix-2.93.0/share`
 - nixpkgs: `/nix/store/5jrv34dcsm9zjl666ann69sw5k4rv30w-source`
```

Here's the full build log as well in case it contains any helpful tidbits: [output.txt](https://github.com/user-attachments/files/21675283/output.txt)

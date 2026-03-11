From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.devexcuses-nvim: init at 2026-03-11
Date: Wed, 11 Mar 2026 22:40:33 +0000
Message-ID: <499011.c4042694651@nixpkgs.nixlore.dev>
In-Reply-To: <499011@nixpkgs.nixlore.dev>
References: <499011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499011#issuecomment-4042694651
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
nix run nixpkgs#vimPluginsUpdater add https://github.com/mahyarmirrashed/devexcuses.nvim
these 2 paths will be fetched (36.9 KiB download, 177.8 KiB unpacked):
  /nix/store/8baadyx5j40r8plfw9sbnaq70j5vlqnn-python3.13-nixpkgs-plugin-update-0.1.0
  /nix/store/c368ywn4782lb5rgfb0ykq48d2cyn5b3-vim-plugins-updater-0.1
copying path '/nix/store/8baadyx5j40r8plfw9sbnaq70j5vlqnn-python3.13-nixpkgs-plugin-update-0.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c368ywn4782lb5rgfb0ykq48d2cyn5b3-vim-plugins-updater-0.1' from 'https://cache.nixos.org'...
path is '/nix/store/0yz9ah3nq05gazq5paw3wxblggvcjaqd-0bd585fd00f2c2290d541a8846a6649c1b71854a.tar.gz'
path is '/nix/store/0yz9ah3nq05gazq5paw3wxblggvcjaqd-0bd585fd00f2c2290d541a8846a6649c1b71854a.tar.gz'
1 of 1806 were checked
updated pkgs/applications/editors/vim/plugins/generated.nix
committing to nixpkgs "vimPlugins.devexcuses-nvim: init at 0-unstable-2026-03-11

https://github.com/mahyarmirrashed/devexcuses.nvim"
```

Was gonna force push, but you did it on master instead of a feature branch.

From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.run-nvim: init at 2.0.0
Date: Sat, 02 May 2026 11:44:10 +0000
Message-ID: <515800.c4363708831@nixpkgs.nixlore.dev>
In-Reply-To: <515800@nixpkgs.nixlore.dev>
References: <515800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515800#issuecomment-4363708831
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add a single plugin, you can run

```
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "[owner]/[name]"'.
```

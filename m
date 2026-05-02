From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.run-nvim: init at 2.0.0
Date: Sat, 02 May 2026 11:56:50 +0000
Message-ID: <515800.c4363728414@nixpkgs.nixlore.dev>
In-Reply-To: <515800@nixpkgs.nixlore.dev>
References: <515800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515800#issuecomment-4363728414
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't forget to rollback your branch

```
git reset --hard HEAD~1
```

Also, since this is a codeberg plugin, you should specify URL instead of `owner/name`

```
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "https://codeberg.org/ssnoer/run.nvim"'.
```

The updater should automatically commit your changes with a proper message

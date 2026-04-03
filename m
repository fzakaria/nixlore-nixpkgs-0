From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gitlineage: init at 0-unstable-2026-02-14
Date: Fri, 03 Apr 2026 21:51:48 +0000
Message-ID: <506369.r4057440929@nixpkgs.nixlore.dev>
In-Reply-To: <506369@nixpkgs.nixlore.dev>
References: <506369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506369#pullrequestreview-4057440929
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please recreate this PR using

```sh
git reset --hard HEAD~1
nix-build -A vimPluginsUpdater
./result/bin/vim-plugins-updater add 'https://github.com/LionyxML/gitlineage.nvim'
git push -f
```

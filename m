From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sonarqube-nvim: init at 2026-02-13
Date: Sat, 14 Feb 2026 09:33:59 +0000
Message-ID: <490291.c3901573432@nixpkgs.nixlore.dev>
In-Reply-To: <490291@nixpkgs.nixlore.dev>
References: <490291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490291#issuecomment-3901573432
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not needed to update the full `vimPlugins` package set when adding a plugin.

You can do the following instead:
```
nix run .#vimPluginsUpdater -- add iamkarasik/sonarqube.nvim
```
Also, the PR should be named `vimPlugins.sonarqube-nvim: init at 2026-02-13`.
Please, feel free to ping me if you have any additional question :)

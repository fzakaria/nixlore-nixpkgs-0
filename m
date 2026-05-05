From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.zenburn: wrong licence
Date: Tue, 05 May 2026 10:04:59 +0000
Message-ID: <516769.c4378279906@nixpkgs.nixlore.dev>
In-Reply-To: <516769@nixpkgs.nixlore.dev>
References: <516769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516769#issuecomment-4378279906
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is because GitHub returns a 404 for the license: https://api.github.com/repos/jnurmine/Zenburn/license (as there's no license file in https://github.com/jnurmine/Zenburn)

It probably just needs adding to `overrides.nix` like we have for other packages: https://github.com/NixOS/nixpkgs/blob/f814e3dbc2c659cf3d9058c8b323eaf970622e17/pkgs/applications/editors/vim/plugins/overrides.nix#L155-L159

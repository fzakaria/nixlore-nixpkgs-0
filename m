From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Sun, 28 Sep 2025 01:46:40 +0000
Message-ID: <445407.c3342180127@nixpkgs.nixlore.dev>
In-Reply-To: <445407@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#issuecomment-3342180127
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ditto` is impure and closed source so we shouldn't use that.

Other packages are also trying to avoid `ditto`:
https://github.com/NixOS/nixpkgs/blob/60df26f7e0c4a30692d4d7c17be8b8f5636648c7/pkgs/by-name/lu/lua-language-server/package.nix#L80-L87

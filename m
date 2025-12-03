From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmdman: init at 0.1.0
Date: Wed, 03 Dec 2025 15:09:22 +0000
Message-ID: <465505.c3607324056@nixpkgs.nixlore.dev>
In-Reply-To: <465505@nixpkgs.nixlore.dev>
References: <465505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465505#issuecomment-3607324056
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your contribution. Since nixpkgs does not allow packages without much maturity or adoption and the package does not have any stars or forks and it is just uploaded recently, this is not acceptable at now. If it gets more maturity or adoption, we can reconsider it.

Since you are the author of the package, if you want to distribute your software to Nix users immediately, you can upload your package to NUR. At the meanwhile, i notice that you have add a flake to the package, so you can also add `nix run github:nusendra/cmdman` to README to hint nix user. (note that the flake.nix in the package seems to be broken.)

Refer to https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package

Feel free to reopen the pr if it is ready!

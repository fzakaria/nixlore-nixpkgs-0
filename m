From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone: 0.5.0 Fail to load firmware xone_dongle_02e6.bin
Date: Sat, 17 Jan 2026 20:00:13 +0000
Message-ID: <471331.c3764274490@nixpkgs.nixlore.dev>
In-Reply-To: <471331@nixpkgs.nixlore.dev>
References: <471331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471331#issuecomment-3764274490
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can git clone my branch, rebase it on nixos-unstable, and then rebuild your nix config with the extra option `--override-input nixpkgs ./`

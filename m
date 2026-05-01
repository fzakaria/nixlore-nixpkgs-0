From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casacpp, libsakura, python3Packages.{casaconfig,casatools,casatasks}: init; casacore: update build inputs
Date: Fri, 01 May 2026 03:37:21 +0000
Message-ID: <507670.rc3171961716@nixpkgs.nixlore.dev>
In-Reply-To: <507670.patch.2c57d93813ca@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev> <507670.patch.2c57d93813ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670#discussion_r3171961716
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/casatasks/default.nix b/pkgs/development/python-modules/casatasks/default.nix

format = other & manual setup.py invocation is necessary because the modern isolated build wouldn't see $HOME/.casa?

if that's not the problem `writableTmpDirAsHomeHook` + pre(build?) doing this config.py setup might work without needing this kinda legacy approach

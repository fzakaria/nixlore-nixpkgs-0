From: "zzzealed" <zzzealed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.steam.enable: Not launching at all
Date: Sat, 22 Nov 2025 13:15:11 +0000
Message-ID: <447318.c3566700959@nixpkgs.nixlore.dev>
In-Reply-To: <447318@nixpkgs.nixlore.dev>
References: <447318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447318#issuecomment-3566700959
X-GitHub-Login: zzzealed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah my issue was related to https://github.com/Supreeeme/xwayland-satellite/issues/282 as @amaanq wrote. \
A temporary workaround is running `wl-copy --clear` and then Steam should launch. Or alternatively use their flake.

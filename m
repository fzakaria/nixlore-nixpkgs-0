From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sane-airscan`: `libsane-airscan.so.1` No such file or directory
Date: Sat, 15 Aug 2026 12:35:34 +0000
Message-ID: <551744.c5302248042@nixpkgs.nixlore.dev>
In-Reply-To: <551744@nixpkgs.nixlore.dev>
References: <551744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551744#issuecomment-5302248042
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you check that:
- `$LD_LIBRARY_PATH` is `/etc/sane-libs` (see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/sane.nix#L34 )
- `/etc/sane-libs` contains `libsane-airscan.so.1`
Also, are you using any overlay mixing stable and unstable ?

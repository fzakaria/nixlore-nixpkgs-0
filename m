From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.22.8 -> 2.0.6
Date: Thu, 23 Jul 2026 17:00:21 +0000
Message-ID: <543611.c5061149934@nixpkgs.nixlore.dev>
In-Reply-To: <543611@nixpkgs.nixlore.dev>
References: <543611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543611#issuecomment-5061149934
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found that there's a `LD_PRELOAD` workaround for the gamemode issue. Played around with the wrapper too, used `--set` to find some missing runtime dependencies as well. Took a cue from https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ga/gamemode/preload-nix-workaround.patch

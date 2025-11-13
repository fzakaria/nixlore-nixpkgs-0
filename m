From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] hunspellDicts: Clean up package set, use fixed-point helpers (finalAttrs)
Date: Thu, 13 Nov 2025 22:15:55 +0000
Message-ID: <453947.rc2525104283@nixpkgs.nixlore.dev>
In-Reply-To: <453947.patch.bee8cecbecdb@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev> <453947.patch.bee8cecbecdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947#discussion_r2525104283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix

`hunspellDicts: mkDict to fixed-point args` also has conversions to sri hashes

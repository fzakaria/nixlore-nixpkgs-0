From: "maresb" <maresb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: simplify as a wrapper over mamba-cpp
Date: Sat, 15 Nov 2025 13:08:37 +0000
Message-ID: <460788.c3536472476@nixpkgs.nixlore.dev>
In-Reply-To: <460788@nixpkgs.nixlore.dev>
References: <460788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460788#issuecomment-3536472476
X-GitHub-Login: maresb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very new to Nix, so I didn't realize that this PR is for a separate derivation. I agree with @Aleksanaa that an alias to mamba-cpp with the symlink there would be preferable to a separate derivation.

(@Aleksanaa: minor spelling note, it's maMba :heavy_check_mark:, not maNba :x:.)

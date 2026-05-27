From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: remove unnecessary bwrap wrapper
Date: Wed, 27 May 2026 19:56:53 +0000
Message-ID: <524488.c4558169606@nixpkgs.nixlore.dev>
In-Reply-To: <524488@nixpkgs.nixlore.dev>
References: <524488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524488#issuecomment-4558169606
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the mentioned lines (84-89) and Steam launched successfully for me. (no bwrap error) 

It still failed to launch inside the `/run/wrappers/bin/gamescope`. I guess gamescope is not dropping the capabilities like Hyprland.

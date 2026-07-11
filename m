From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.catppuccin: fix build with matplotlib 3.11+
Date: Sat, 11 Jul 2026 09:16:28 +0000
Message-ID: <540569.c4944270211@nixpkgs.nixlore.dev>
In-Reply-To: <540569@nixpkgs.nixlore.dev>
References: <540569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540569#issuecomment-4944270211
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add a patch for `catppuccin-gtk`, since it was failing to build now that python314 is the default.

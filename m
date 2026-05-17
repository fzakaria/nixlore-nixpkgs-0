From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 3.0.8 -> 3.2.4
Date: Sun, 17 May 2026 17:40:43 +0000
Message-ID: <505244.c4471865783@nixpkgs.nixlore.dev>
In-Reply-To: <505244@nixpkgs.nixlore.dev>
References: <505244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505244#issuecomment-4471865783
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gimptool still seems to output 3.0 as the plugin dir, adjusting to that.
Uses the api version which is kept at 3.0: https://gitlab.gnome.org/GNOME/gimp/-/blob/master/meson.build?ref_type=heads#L58.

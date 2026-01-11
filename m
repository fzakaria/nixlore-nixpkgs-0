From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdePackages: Gear 25.08.1 -> 25.08.2
Date: Sun, 11 Jan 2026 15:27:04 +0000
Message-ID: <450440.c3734809259@nixpkgs.nixlore.dev>
In-Reply-To: <450440@nixpkgs.nixlore.dev>
References: <450440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450440#issuecomment-3734809259
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I didn't make the problem clear. With the propagatedBuildInputs change, boost.dev, instead of boost, is installed to users' system. The boost.dev package is 146.7MiB while the boost package is only 14.6MiB. And a dev package shouldn't be installed to users' system at all. And gnome-shell depends on libphonenumber (gnome-shell -> evolution-data-server -> libphonenumber) so lots of users are affected.

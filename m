From: "twassman" <twassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nautilus: artifacts and crash after update to mesa 25.3.0, also affects other GTK4 applications
Date: Fri, 21 Nov 2025 11:30:04 +0000
Message-ID: <463220.c3562619965@nixpkgs.nixlore.dev>
In-Reply-To: <463220@nixpkgs.nixlore.dev>
References: <463220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463220#issuecomment-3562619965
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [apparent fix](https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/9128) is included in GTK 4.20.3 & 4.21.2, the former of which was just merged into staging-next with #463695. (Edit: Whoops, this was already noted. Leaving this here incase the cross-references are useful.)

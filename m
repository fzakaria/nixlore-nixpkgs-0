From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Sun, 22 Mar 2026 16:25:07 +0000
Message-ID: <501286.c4106543636@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4106543636
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped a few more packages and got `nixosTests.gnome` to complete (on aarch64-linux) on my branch https://github.com/nekowinston/nixpkgs/tree/gnome-50-bump if that's any help. I couldn't get past the `testGtk4Warnings.sh` test in `gjs`, don't really know how to fix it atm.

From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnujump: move icon to spec-compliant location
Date: Tue, 10 Mar 2026 07:25:40 +0000
Message-ID: <498411.rc2909861659@nixpkgs.nixlore.dev>
In-Reply-To: <498411.patch.b17007e445fd@nixpkgs.nixlore.dev>
References: <498411@nixpkgs.nixlore.dev> <498411.patch.b17007e445fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498411#discussion_r2909861659
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnujump/gnujump.png b/pkgs/by-name/gn/gnujump/gnujump.png

please run `oxipng -Z` on the file to reduce its size.

We could even use `skins/default/hero1.0.png` but unfortunately the background is not completely transparent but has a slight green tint. Though maybe that's ok.

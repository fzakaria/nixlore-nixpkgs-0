From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix build on case-insensitive filesystems; add install check
Date: Wed, 24 Sep 2025 15:42:24 +0000
Message-ID: <445168.c3329534904@nixpkgs.nixlore.dev>
In-Reply-To: <445168@nixpkgs.nixlore.dev>
References: <445168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445168#issuecomment-3329534904
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, it seems that the "true upstream" https://deb.debian.org/debian/pool/main/d/dpkg/dpkg_1.21.22.tar.xz does not have this `scripts/t/DpkgBuildTree.t` file? Just found that out when I was just about to send an email.

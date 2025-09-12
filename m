From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: Skip umlaut test that fails on ZFS
Date: Fri, 12 Sep 2025 20:54:53 +0000
Message-ID: <427579.c3286796110@nixpkgs.nixlore.dev>
In-Reply-To: <427579@nixpkgs.nixlore.dev>
References: <427579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427579#issuecomment-3286796110
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also run into this on one of my hosts. `normalization` is set to `formD`, which implicitly sets `utf8only` to `on`. It comes as no surprise, but the effect isn't restricted to gnome - as long as `gjs` is pulled as a dependency to something it will fail.

Additionally this particular host is on the stable branch of nixpkgs - when a fix is merged a backport would be welcomed

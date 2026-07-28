From: "an1nf" <an1nf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deluge: No module named pkg_resources
Date: Tue, 28 Jul 2026 17:38:24 +0000
Message-ID: <540545.c5107614190@nixpkgs.nixlore.dev>
In-Reply-To: <540545@nixpkgs.nixlore.dev>
References: <540545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540545#issuecomment-5107614190
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened #546761 pinning `setuptools_80` for `deluge`.

I looked into avoiding the pin (a standalone `pkg_resources`-only package, and adding `setuptools_80` alongside the regular `setuptools`), but neither works cleanly. So this is a temporary pin until upstream migrates (deluge-torrent/deluge#485, #488, #501) and cuts a release.

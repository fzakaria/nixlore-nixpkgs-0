From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME updates 2026-01-13
Date: Wed, 14 Jan 2026 17:55:51 +0000
Message-ID: <479713.r3662048374@nixpkgs.nixlore.dev>
In-Reply-To: <479713@nixpkgs.nixlore.dev>
References: <479713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479713#pullrequestreview-3662048374
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. Upstream diffs look okay.

Interesting changes:

- g-c-c changed [variables passed to systemd-localed](https://gitlab.gnome.org/GNOME/gnome-control-center/-/merge_requests/3025)  – looks okay
- eog [switched to rDNS](https://gitlab.gnome.org/GNOME/eog/-/commit/3c91ec46018997b4700a0bc45dcd77d021b49d8d) – no references in Nixpkgs
- eog [started listing `image/heic` support](https://gitlab.gnome.org/GNOME/eog/-/commit/a1010aa1c264491361ccbf85805d9c6de9bc992f) – we already pull in libheif

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>

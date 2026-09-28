From: "bbalp" <bbalp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: 1.16.6 -> 1.16.7
Date: Mon, 28 Sep 2026 17:42:51 +0000
Message-ID: <552987.c5875382971@nixpkgs.nixlore.dev>
In-Reply-To: <552987@nixpkgs.nixlore.dev>
References: <552987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552987#issuecomment-5875382971
X-GitHub-Login: bbalp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New security fixes backported on [1.16.x](https://github.com/flatpak/flatpak/commits/flatpak-1.16.x/), from <https://github.com/flatpak/flatpak/releases/tag/1.18.4>.

This is not yet backported in Debian, but Simon McVittie (Debian maintainer) contributed to these backports in 1.16.x, and these vulnerabilities are flagged on trixie's flatpak. <https://tracker.debian.org/pkg/flatpak>

Edit: Now accepted in Debian's stable-security

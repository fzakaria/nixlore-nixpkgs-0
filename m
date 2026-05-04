From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: fix licenses
Date: Mon, 04 May 2026 03:47:54 +0000
Message-ID: <516219.c4368061363@nixpkgs.nixlore.dev>
In-Reply-To: <516219@nixpkgs.nixlore.dev>
References: <516219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516219#issuecomment-4368061363
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That commit mentions 3+, where's 2+ mentioned?

in `COPYING` file (no suffix), and the lines aren't wrapped:
> The qBittorrent source code is licensed under the GNU General Public License, version 2 or (at your option) any later version (GPLv2+).
However, the binary distribution is licensed under GNU General Public License, version 3 or (at your option) any later version (GPLv3+),
because it contains GPLv3+ assets (eg images). In both cases, the following special exception is added: [SSL exception, i guess]

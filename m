From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Sat, 07 Mar 2026 03:58:22 +0000
Message-ID: <496407.c4015471603@nixpkgs.nixlore.dev>
In-Reply-To: <496407@nixpkgs.nixlore.dev>
References: <496407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496407#issuecomment-4015471603
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor tweak to use `$out/etc/xdg/qman`, I had put `$out/etc/qman` before because I wasn't sure if it made sense to keep the `xdg` dir when we're no longer at the filesystem root, but a quick grep through nixpkgs shows plenty of other references to `$out/etc/xdg/somename` so I may as well keep it.

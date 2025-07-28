From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 05:02:59 +0000
Message-ID: <428972.c3125495046@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3125495046
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> disables `autovt@tty1.service` altogether when a display manager is enabled. This has the drawback that there won't be a getty on `tty1` when the system boots into `multi-user.target` rather than `graphical.target`

Even when sx or startx is enabled? Or am i fine when using those?

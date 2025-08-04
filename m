From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 04 Aug 2025 17:05:06 +0000
Message-ID: <428972.c3151613048@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3151613048
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `autovt@tty1.service` should be pulled in to `getty.target`

Not after #429845 (I guess). I've put it back there, and it's working…

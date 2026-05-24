From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmscon: spawn kmscon on tty1 only if the display manager is disabled
Date: Sun, 24 May 2026 11:11:42 +0000
Message-ID: <523569.c4528304389@nixpkgs.nixlore.dev>
In-Reply-To: <523569@nixpkgs.nixlore.dev>
References: <523569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523569#issuecomment-4528304389
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Pulling kmscon in via `getty.target` doesn't do anything for me, but using `multi-user.target` worked. Should we do it instead?~~

We forgot to add `getty.target` and `getty-pre.target` as upstream units.

From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmscon: spawn kmscon on tty1 only if the display manager is disabled
Date: Mon, 25 May 2026 11:59:26 +0000
Message-ID: <523569.c4534076273@nixpkgs.nixlore.dev>
In-Reply-To: <523569@nixpkgs.nixlore.dev>
References: <523569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523569#issuecomment-4534076273
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you disable `console.enable`?

Yeah. Turns out it also affects whether getty was enabled or not.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: remove by-name overrides (part 2)
Date: Sun, 25 Jan 2026 19:12:55 +0000
Message-ID: <483689.c3797109676@nixpkgs.nixlore.dev>
In-Reply-To: <483689@nixpkgs.nixlore.dev>
References: <483689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483689#issuecomment-3797109676
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I once heard an objection to this kind of changes that sounds similarly to this: "If someone has (e.g in the case of `sile`), a user that has an override such as `sile.override { lua = lua5_4; };` will all of a sudden experience an error that will be unclear and force them to read the expression in Nixpkgs."

I think the above is a small price to pay, but is this a consensus?

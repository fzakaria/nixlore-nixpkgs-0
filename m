From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autoUpgrade: re-introduce reboot triggers
Date: Sat, 03 Jan 2026 14:56:22 +0000
Message-ID: <476361.c3707108559@nixpkgs.nixlore.dev>
In-Reply-To: <476361@nixpkgs.nixlore.dev>
References: <476361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476361#issuecomment-3707108559
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, regarding:

> [...] except the restart-networking one, which is also broken on master

It seems that `mstpd` (that that test relies on) doesn't build on master anymore - it does build on 25.11, so I'll try bisecting it.

Note that it's ofc. unrelated to the changes here, wanted to leave a trail just-in-case.

Edit: ok, fix at https://github.com/NixOS/nixpkgs/pull/476636.

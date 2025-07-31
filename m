From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Thu, 31 Jul 2025 11:31:01 +0000
Message-ID: <428972.c3139584381@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3139584381
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tuigreet works fine however on my desktop I like to login directly through the TTY without any DM. This seems to have changed the behaviour of that.

Previously, the boot logs would be cleared before the login prompt.
And also, I was previously able to make TTY1 only ask for my username.

Afaik it's this PR that seems to have broken both of these for me and I have no idea why.

From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_papra_26.4.0_=E2=86=92_26.5.0?=
Date: Fri, 12 Jun 2026 12:51:36 +0000
Message-ID: <530865.c4691413204@nixpkgs.nixlore.dev>
In-Reply-To: <530865@nixpkgs.nixlore.dev>
References: <530865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530865#issuecomment-4691413204
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will look into upgrading to pnpm11 while you're attempting to bump the package then. If you need some further help feel free to drop me a message or open your update attempt as a draft pr so we have somewhere to discuss :D

> By the way [@MiniHarinn](https://github.com/MiniHarinn) any idea why https://github.com/NixOS/nixpkgs/pull/507696/changes#diff-bc9bb7ef22534ad63277945fab454f93390891f103e5ca8f6c98d6fd447e3786R96 didn't notify us of 26.4.1 and 26.4.2?

I guess something is broken when r-ryantm attempt to update our package at 26.4.1 and by the time 26.4.2 arrive its already broken with `sharp/node-addon-api` issue: https://nixpkgs-update-logs.nix-community.org/papra/2026-05-23.log

From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcc: turn off executable stack
Date: Sat, 12 Sep 2026 15:02:19 +0000
Message-ID: <497678.c5646684407@nixpkgs.nixlore.dev>
In-Reply-To: <497678@nixpkgs.nixlore.dev>
References: <497678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497678#issuecomment-5646684407
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @RossComputerGuy could you take a look at this?
It should fix pthread_exit for pkgsLLVM. I believe this is an acceptable fix fow now, at least until we have llvm-libgcc (at which point libgcc becomes obsolte for the pkgsLLVM usecase).

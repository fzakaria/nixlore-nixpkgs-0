From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umami: update to nodejs_26
Date: Tue, 01 Dec 2026 11:52:00 +0000
Message-ID: <595997.c7310264759@nixpkgs.nixlore.dev>
In-Reply-To: <595997@nixpkgs.nixlore.dev>
References: <595997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595997#issuecomment-7310264759
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nodejs 24.22.x crashes on every webassembly module of prisma 7 on riscv64 https://github.com/nodejs/node/issues/67066 nodejs 26.X contains that v8 fix

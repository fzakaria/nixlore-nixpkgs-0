From: "a-panda-miner" <a-panda-miner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] zellij: 0.43.1 -> 0.44.1
Date: Sat, 25 Apr 2026 15:00:48 +0000
Message-ID: <513117.c4319899712@nixpkgs.nixlore.dev>
In-Reply-To: <513117@nixpkgs.nixlore.dev>
References: <513117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513117#issuecomment-4319899712
X-GitHub-Login: a-panda-miner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to update my system and it failed because of Zellij@0.44.1:
'Executing cargoBuildHook
cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
error: rustc 1.91.1 is not supported by the following packages:
  zellij@0.44.1 requires rustc 1.92'

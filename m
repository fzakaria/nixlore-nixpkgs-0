From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Tue, 17 Mar 2026 19:04:04 +0000
Message-ID: <485812.c4077346486@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4077346486
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still doesn't build.. I got an error relating to thrift in jcef from running `NIXPKGS_ALLOW_UNFREE=1 nix build github:Awakened-Redstone/nixpkgs/jetbrains-jdk-25#jetbrains.jdk --impure --system "x86_64-linux"`

That's weird. I have recompiled it multiple times now without issues.

The logs don't mention on the reason for why it was killed, but maybe dmesg may have something.
I only measured `421 MiB` from `/run/current-system/sw/bin/time -f "%M"`, so OOM kill is unlikely

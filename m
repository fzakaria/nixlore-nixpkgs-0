From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Tue, 31 Mar 2026 19:20:24 +0000
Message-ID: <485812.c4164899105@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4164899105
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the JetBrains IDEs still use 21, we need to keep a copy of 21 in the tree. We had an older version in nixpkgs just for the IDEs until a few months ago, because they only recently switched to 21.

26.1 should use JBR 25 at runtime, but last time I checked it was using Java 17 for building.
I also don't know if it doesn't build in Java 25 in general or if something else is causing this error to happen.

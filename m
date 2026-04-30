From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Thu, 30 Apr 2026 06:25:07 +0000
Message-ID: <485812.c4350158629@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4350158629
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit more complicated overall.The change 21->25 in itself is breaking, but Jetbrains JDK is quite special and typically not genernal use overall. You also changed depending packages back to 21, so in-tree this is not breaking. In the end we would have more problems if we don't merge it, as we have quite a few unsatisfied JetBrains IDE users then. IMO providing them with a working IDE is the primary goal of this package.

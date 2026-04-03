From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Fri, 03 Apr 2026 00:03:52 +0000
Message-ID: <485812.c4181080655@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4181080655
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add a copy of JBR 21 with no JCEF to the tree, see #478430 as an example (where we dropped 17) & configure the JetBrains IDEs open source builds to use it, see
> 
> https://github.com/NixOS/nixpkgs/blob/e4c4d5c08d26d52f3dd2120df750e5fd8bc5bd9b/pkgs/applications/editors/jetbrains/source/build.nix#L48
> 
> If this works & the IDEs run at runtime with 25 we can use it at runtime, but we need to test. Otherwise we should also keep a copy of 21 with JCEF and point the IDEs to use it at runtime

I'll look into it. It should be simple but I'm a bit busy, so I may not be able to get it done and tested tomorrow.

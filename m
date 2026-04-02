From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Thu, 02 Apr 2026 23:58:51 +0000
Message-ID: <485812.c4181066527@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4181066527
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where are you getting this from? Right now we use the same to build & run and the binaries provided by JetBrains are also using 21 during runtime

[Earlier in the PR](https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3831404743) I looked into the sources for EA build and checked the bundled JBR from in some versions, with the EA 2 reporting JBR 25

There I also mentioned where the JBR version is set in the build process.

I did get confused on the compiling with Java 17 part tho, that was wrong.

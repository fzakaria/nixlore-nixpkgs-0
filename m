From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Tue, 31 Mar 2026 16:13:07 +0000
Message-ID: <485812.c4163790500@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4163790500
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What went wrong:
> 25.0.2

Why is gradle like this...

Looking at the full logs, both pycharm and idea fail with `java:ERROR:exporting a package from system module java.base is not allowed with --release`
animeko failed because it's on gradle `8.14.4`, gradle only supports Java 25 since `9.1.0`

I'm unsure on why the ide compilation error and what is the preferred approach to the animeko build failure (patch to use newer a gradle version, if it works with Java 25, or just have jbr21 as a package)

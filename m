From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.jdk: 21.0.7 -> 21.0.8
Date: Wed, 08 Oct 2025 09:35:24 +0000
Message-ID: <449637.c3380670711@nixpkgs.nixlore.dev>
In-Reply-To: <449637@nixpkgs.nixlore.dev>
References: <449637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449637#issuecomment-3380670711
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introducing more `.overrideAttrs` inside Nixpkgs isn't good (it's explicitly discouraged by `pkgs/README.md`). I'll accept this for now, but want to clean up this soon. I opened a issue with JetBrains: https://youtrack.jetbrains.com/issue/JBR-9455/JCEF-fails-to-compile-with-thrift-0.21

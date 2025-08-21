From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.05] jdk: 21.0.7+6 -> 21.0.8+9
Date: Thu, 21 Aug 2025 21:16:50 +0000
Message-ID: <435652.c3212097856@nixpkgs.nixlore.dev>
In-Reply-To: <435652@nixpkgs.nixlore.dev>
References: <435652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435652#issuecomment-3212097856
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested build locally, it works just fine:

```bash
$ nix build .#jdk21_headless
$ ./result/bin/java --version
openjdk 21.0.8 2025-07-15
OpenJDK Runtime Environment (build 21.0.8+9-nixos)
OpenJDK 64-Bit Server VM (build 21.0.8+9-nixos, mixed mode, sharing)
```

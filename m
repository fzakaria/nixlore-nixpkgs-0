From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Fri, 13 Feb 2026 00:39:07 +0000
Message-ID: <487045.c3894170832@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3894170832
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Trivaris I just tested the `steam-millennium` package (using `nixpkgs-review pr 487045`), and after the build completes, when I run `results/steam-millennium-x86_64-linux/bin/steam` I'm getting the following as steam launches, and millennium appears to not load.

```
[29:48.018] BOOTSTRAP-INFO Setting up proxy hooks...
[29:48.018] BOOTSTRAP-INFO Bootstrap library loaded successfully. Using Millennium library at: /usr/lib/millennium/libmillennium_x86.so
[29:48.018] BOOTSTRAP-ERROR Failed to load Millennium library: /usr/lib/millennium/libmillennium_x86.so: cannot open shared object file: No such file or directory
```

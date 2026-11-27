From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] or-tools, openroad: fix build with swig 4.5
Date: Fri, 27 Nov 2026 17:36:43 +0000
Message-ID: <594235.c7224597111@nixpkgs.nixlore.dev>
In-Reply-To: <594235@nixpkgs.nixlore.dev>
References: <594235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594235#issuecomment-7224597111
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A python3Packages.ortools
these 3 paths will be fetched (15.44 MiB download, 78.25 MiB unpacked):
  /nix/store/yzrfbwn3zq4vidgmqcbrn4s7xwbqbvm5-or-tools-9.15
  /nix/store/d8m3rkqfzrigmqppx2ypfcfmvyhw0xx0-or-tools-9.15-python
  /nix/store/aj0fp8z2qh67dxxpsiqf5325px3bs6zz-python3.14-ortools-9.15
```

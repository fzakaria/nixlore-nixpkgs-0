From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Fri, 25 Sep 2026 20:07:20 +0000
Message-ID: <543621.c5838820160@nixpkgs.nixlore.dev>
In-Reply-To: <543621@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#issuecomment-5838820160
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried writing a failing test with `--same-dir` but was unable to do so. Didn't look super hard into it, I basically just tried:
```bash
$ mkdir -pm 700 ~/test
$ cd ~/test
$ navidrome-cli --help
```

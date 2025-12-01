From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icemon: 3.3 -> 3.3-unstable-2025-05-15, fix build, migrate to pkgs/by-name
Date: Mon, 01 Dec 2025 14:22:38 +0000
Message-ID: <461826.r3525248471@nixpkgs.nixlore.dev>
In-Reply-To: <461826@nixpkgs.nixlore.dev>
References: <461826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461826#pullrequestreview-3525248471
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
./result/bin/icemon --help                                                                                                                                                          fix-icemon ⍟6  ✔  01:29  15:21
Usage: ./result/bin/icemon [options]
Icecream Monitor for Qt

Options:
  -h, --help                  Displays help on commandline options.
  --help-all                  Displays help, including generic Qt options.
  -v, --version               Displays version information.
  -n, --netname <name>        Icecream network name.
  -s, --scheduler <hostname>  Icecream scheduler hostname
  -p, --port <port>           Icecream scheduler port
  --testmode                  Testing mode.
```
- [x] binaries work in so far that `--help` section is output and `--testmode` works

Reviewed-by: Emantor <Emantor@users.noreply.github.com>

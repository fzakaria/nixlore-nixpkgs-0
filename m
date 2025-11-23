From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc15: fix build on aarch64-darwin
Date: Sun, 23 Nov 2025 02:30:24 +0000
Message-ID: <461497.c3567397117@nixpkgs.nixlore.dev>
In-Reply-To: <461497@nixpkgs.nixlore.dev>
References: <461497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461497#issuecomment-3567397117
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat seems to build for me via Rosetta 2

```
$ nix build .\#legacyPackages.x86_64-darwin.gcc15 -L --print-out-paths 
/nix/store/lxa0hqazmrq0829iplg1b44hn1j9w1qs-gcc-wrapper-15.2.0-man
/nix/store/xdyarnp6miv5gn2xqbhk1sh1r31igv5k-gcc-wrapper-15.2.0
```

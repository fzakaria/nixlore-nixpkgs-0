From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ncps: 0.8.4 -> 0.8.5
Date: Sun, 15 Feb 2026 18:37:24 +0000
Message-ID: <490669.c3904969606@nixpkgs.nixlore.dev>
In-Reply-To: <490669@nixpkgs.nixlore.dev>
References: <490669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490669#issuecomment-3904969606
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be failing on my mac

```
[nix-shell:~/.cache/nixpkgs-review/pr-490669/nixpkgs]$ nix build .#ncps -L
warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
source> structuredAttrs is enabled
source>
source> trying https://github.com/kalbasit/ncps/archive/refs/tags/v0.8.5.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 392178   0 392178   0     0 542406     0  --:--:-- --:--:-- --:--:--  2241k
source> unpacking source archive /nix/var/nix/builds/nix-7537-3096047907/download.tar.gz
error: fixed-output derivations must not reference store paths: '/nix/store/lbiyp0xwwyvz3an2aqg32di94r92frk3-source.drv' references 1 distinct paths, e.g. '/nix/store/7h6icyvqv6lqd0bcx41c8h3615rjcqb2-libiconv-109.100.2'
error: Cannot build '/nix/store/6mwx0pjdpjnxxzcvwkmahjsdk7vypbkk-ncps-0.8.5-go-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qz3fx7lyyha6mwwcrwl6fifsi54k29j5-ncps-0.8.5-go-modules
error: Cannot build '/nix/store/q202j4sk4sf9fxw3d2kw6zvr65f0avmj-ncps-0.8.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c9di78n2bwh5j7z0lqvshwjmcwsdgan7-ncps-0.8.5
error: Cannot build '/nix/store/6qfgxr1gc5mqc1795mi9j9hs5807vhlw-ncps-dbmate-wrapper-0.8.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m3d76q9hbc4bm9yqk1l1hczznmqbdpd0-ncps-dbmate-wrapper-0.8.5
```

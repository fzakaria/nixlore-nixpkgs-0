From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane-backends-1.4.0: hang on lt-scanimage: trying to stop scanner
Date: Mon, 11 Aug 2025 10:45:11 +0000
Message-ID: <431528.c3174194367@nixpkgs.nixlore.dev>
In-Reply-To: <431528@nixpkgs.nixlore.dev>
References: <431528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431528#issuecomment-3174194367
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what revision of nixpkgs are you using *exactly* ? The nix-info output in the issue suggests 18b83096918e but on this revision sane-backends is cached:
```
$  nix-build -A sane-backends
these 2 paths will be fetched (4.47 MiB download, 22.44 MiB unpacked):
  /nix/store/8w70x7yipnn9cclpx2vpjh8bj8886qw5-poppler-glib-25.05.0
  /nix/store/hc111g7k19hmwz6h8f8gq1wwial51v4i-sane-backends-1.4.0
copying path '/nix/store/8w70x7yipnn9cclpx2vpjh8bj8886qw5-poppler-glib-25.05.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hc111g7k19hmwz6h8f8gq1wwial51v4i-sane-backends-1.4.0' from 'https://cache.nixos.org'...
/nix/store/hc111g7k19hmwz6h8f8gq1wwial51v4i-sane-backends-1.4.0
```
(and I get a different store path than yours)

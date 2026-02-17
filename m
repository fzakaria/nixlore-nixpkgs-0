From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goconvey: fix build with Go 1.25+
Date: Tue, 17 Feb 2026 14:34:20 +0000
Message-ID: <490992.c3915067048@nixpkgs.nixlore.dev>
In-Reply-To: <490992@nixpkgs.nixlore.dev>
References: <490992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490992#issuecomment-3915067048
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get another hash for that patch:
```
a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch> building '/nix/store/n4y51pxql6yl4v5gp8qsn8pm4ki1smdk-a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch.drv'
a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch> structuredAttrs is enabled
a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch> 
a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch> trying https://github.com/smartystreets/goconvey/commit/a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch
a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch>                                  Dload  Upload   Total   Spent    Left  Speed
a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch> 100  3146 100  3146   0     0 12322     0  --:--:-- --:--:-- --:--:-- 12337
error: hash mismatch in fixed-output derivation '/nix/store/n4y51pxql6yl4v5gp8qsn8pm4ki1smdk-a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch.drv':
         specified: sha256-NliiZ+dK1mxF8p5zQJ424Rl3FuIDukTeB1ghPerQYrQ=
            got:    sha256-4JZs4/kxt3KP21q4U8mpBJkueVmRsCsKqST1Cn6ySN8=
```

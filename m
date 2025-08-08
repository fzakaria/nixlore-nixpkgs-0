From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] UFAS fonts: fix disappearing source
Date: Fri, 08 Aug 2025 11:09:07 +0000
Message-ID: <425659.c3167506657@nixpkgs.nixlore.dev>
In-Reply-To: <425659@nixpkgs.nixlore.dev>
References: <425659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425659#issuecomment-3167506657
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs to be backported to 25.05:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure -f flake:nixpkgs/nixos-25.05 symbola -L
source> 
source> trying https://web.archive.org/web/20240212172059/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/Symbola.zip
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
source>   0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
source> curl: (22) The requested URL returned error: 404
```

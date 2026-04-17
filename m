From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.microhs: fix eval
Date: Fri, 17 Apr 2026 18:12:30 +0000
Message-ID: <510899.r4131069590@nixpkgs.nixlore.dev>
In-Reply-To: <510899@nixpkgs.nixlore.dev>
References: <510899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510899#pullrequestreview-4131069590
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this fix the following error?

```log
error: The following attributes were defined both in `pkgs/top-level/all-packages.nix` and elsewhere, most likely in `pkgs/by-name/`: microhs, stac-validator
```

I cannot run `nix-build -A` without commenting out the corresponding lines in `all-packages.nix` ....

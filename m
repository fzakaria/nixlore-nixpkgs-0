From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {_7zz,_7zip-zstd}/setup-hook.sh: don't extract alternate streams; allow safe parent symlinks; _7zip-zstd: install 7z.so on darwin
Date: Fri, 11 Sep 2026 14:02:56 +0000
Message-ID: <562093.c5635568270@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093#issuecomment-5635568270
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hamrs-pro` and `perlPackages.DBDOracle` are broken before this PR anyway due to some unrelated install phase issues.

`jprofiler` is too since it's missing the `-snld`:

https://github.com/NixOS/nixpkgs/blob/0ce913b084635abd375d07f54298028f583c9cbb/pkgs/by-name/jp/jprofiler/package.nix#L108

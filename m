From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker: fix clang-tidy path resolution
Date: Mon, 26 Jan 2026 14:14:49 +0000
Message-ID: <484025.c3799825305@nixpkgs.nixlore.dev>
In-Reply-To: <484025@nixpkgs.nixlore.dev>
References: <484025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484025#issuecomment-3799825305
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I see, that even if the path is correctly set to `clang-tidy` the wrapper script fails with

```
[ERROR 2026-01-26 15:11] -
/nix/store/95a688lk14i0y5y70fwh9qhjd84490yd-clang-tools-21.1.7/bin/clang-tidy: line 27: basename: command not found
/nix/store/95a688lk14i0y5y70fwh9qhjd84490yd-clang-tools-21.1.7/bin/clang-tidy: line 27: /nix/store/mygpiwrw6b4nxab8vb0rmh9xnzmp4w91-clang-21.1.7/bin/: Is a directory
```

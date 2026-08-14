From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libssh2: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 12:58:05 +0000
Message-ID: <551855.c5293549332@nixpkgs.nixlore.dev>
In-Reply-To: <551855@nixpkgs.nixlore.dev>
References: <551855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551855#issuecomment-5293549332
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# Before
$ nix store make-content-addressed /nix/store/1i4n78dd51pw5zx0y186y4ycxmlaimzr-libssh2-1.11.1
rewrote '/nix/store/1i4n78dd51pw5zx0y186y4ycxmlaimzr-libssh2-1.11.1' to '/nix/store/ws5kf1kb561mziw2g02vagq842mf2ffd-libssh2-1.11.1'
# After
$ nix store make-content-addressed /nix/store/qyzv8ix52hmxihca33g6gr7ry5gc1gzm-libssh2-1.11.1
rewrote '/nix/store/qyzv8ix52hmxihca33g6gr7ry5gc1gzm-libssh2-1.11.1' to '/nix/store/ws5kf1kb561mziw2g02vagq842mf2ffd-libssh2-1.11.1'
```

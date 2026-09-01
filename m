From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.39.0 -> 2.45.0
Date: Tue, 01 Sep 2026 18:54:10 +0000
Message-ID: <558431.rc3907351826@nixpkgs.nixlore.dev>
In-Reply-To: <558431.patch.6b2145020c08@nixpkgs.nixlore.dev>
References: <558431@nixpkgs.nixlore.dev> <558431.patch.6b2145020c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558431#discussion_r3907351826
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix

```suggestion
preBuild = ''
    # fixes node_modules/.bin/electron-vite: /usr/bin/env: bad interpreter: No such file or directory
    patchShebangs apps/desktop/node_modules/electron-vite
  '';
```

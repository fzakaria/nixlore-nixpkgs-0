From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.201.8 -> 0.202.5
Date: Wed, 03 Sep 2025 15:25:02 +0000
Message-ID: <439757.c3249721482@nixpkgs.nixlore.dev>
In-Reply-To: <439757@nixpkgs.nixlore.dev>
References: <439757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439757#issuecomment-3249721482
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure about what happened but a hash seems to have changed:

```
error: hash mismatch in fixed-output derivation '/nix/store/pry19y9xicvpsm1lcanvjq0cimckii0n-source.drv':
         specified: sha256-4cP6cohUZdhvr6mvIOozhg1ahEZEypCCjvAz0fjAtec=
            got:    sha256-Q7Ord+GJJcOCH/S3qNwAbzILqQiIC94qb8V+JkzQqaQ=
error: 1 dependencies of derivation '/nix/store/4g3m2rwzc7wq36lgyvx1cks40ai3qgxm-fonts.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p3kwvh3jgplw95cnrsikjxb162pfr3f3-zed-editor-0.202.5-vendor-staging.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lzbwsc6cmcwlv05m03l88hp5949b2c7i-zed-editor-0.202.5-vendor.drv' failed to build
error: 3 dependencies of derivation '/nix/store/mmcmbvyc788igig3w6r0nha4lf7nm9m0-zed-editor-0.202.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cys0rgcvprb61gvlq720yrq54s93kpi9-zed-editor-0.202.5-fish-completions.drv' failed to build
```

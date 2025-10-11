From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.8.5 -> 2.8.11, add completion, adopt
Date: Sat, 11 Oct 2025 21:49:05 +0000
Message-ID: <435943.c3393680204@nixpkgs.nixlore.dev>
In-Reply-To: <435943@nixpkgs.nixlore.dev>
References: <435943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435943#issuecomment-3393680204
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nextcloud31Packages.apps.hmr_enabler.composerVendor`:
```
error: hash mismatch in fixed-output derivation '/nix/store/w5fwl8xl9b6gbc0mdik2pjg5ggig2dfs-hmr_enabler-composer-vendor-0.drv':
         specified: sha256-H+yxviMYc6AuerhYtcHRluRWdS1mmqcSMlN2Q24G1m8=
            got:    sha256-KWvHgPeTLy/a6NusLpKBgYJWjSzc+MNF7cE5u31JqKs=
```
cc @onny

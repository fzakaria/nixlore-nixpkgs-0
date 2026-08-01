From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Sat, 01 Aug 2026 13:20:28 +0000
Message-ID: <547493.r4834725025@nixpkgs.nixlore.dev>
In-Reply-To: <547493@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#pullrequestreview-4834725025
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails:

```
kenjutu-kjn>    Compiling toml_datetime v0.7.3
  kenjutu-kjn> warning: glib-sys@0.18.1: Could not run `PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags glib-2.0 'glib-2.0 >= 2.70'`
  kenjutu-kjn> error: failed to run custom build command for `glib-sys v0.18.1`
  kenjutu-kjn> 
  kenjutu-kjn> Caused by:
  kenjutu-kjn>   process didn't exit successfully: `/build/source/target/release/build/glib-sys-58dfca576331bc0e/build-script-build` (exit status: 1)
```

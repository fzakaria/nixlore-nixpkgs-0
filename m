From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] electron_{39,40}: updates, electron_41: init at 41.0.2
Date: Sun, 15 Mar 2026 11:11:39 +0000
Message-ID: <499678.c4062785349@nixpkgs.nixlore.dev>
In-Reply-To: <499678@nixpkgs.nixlore.dev>
References: <499678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499678#issuecomment-4062785349
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update seems to have broken `electron_39`: https://hydra.nixos.org/build/324092336
specifically: 
```
> applying patch /nix/store/fgsk638kdymd7gk10vs6q9yvxhqh6lkh-39-angle-patchdir.patch
       > can't find file to patch at input line 5
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |diff --git a/patches/config.json b/patches/config.json
       > |index f5dbe8600f..9e1e5e0704 100644
       > |--- a/patches/config.json
       > |+++ b/patches/config.json
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
```

which came with https://github.com/NixOS/nixpkgs/commit/75f3ff834f4b8410b3b0a95765a90c5ad70df9b9

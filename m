From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: 2.3.0 -> 2.6.0
Date: Thu, 10 Sep 2026 20:13:47 +0000
Message-ID: <559323.rc3983089705@nixpkgs.nixlore.dev>
In-Reply-To: <559323.patch.f59e8f8387bb@nixpkgs.nixlore.dev>
References: <559323@nixpkgs.nixlore.dev> <559323.patch.f59e8f8387bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559323#discussion_r3983089705
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix

Does anyone know why we have this no-op `distPhase`? At the very least it should be possible to set `doDist = false;`, but I'm confused how that would ever be relevant. Perhaps this is a remnant of the frontend using `yarnConfigHook`/`fetchYarnDeps` in earlier times?

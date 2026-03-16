From: "LouisJalouzot" <LouisJalouzot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Mon, 16 Mar 2026 14:07:58 +0000
Message-ID: <475273.c4067924608@nixpkgs.nixlore.dev>
In-Reply-To: <475273@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#issuecomment-4067924608
X-GitHub-Login: LouisJalouzot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the package and update script to address all reviewer feedback.

Key changes:
- Refactored to a single derivation using `finalAttrs` and conditional logic (`isLinux`/`isDarwin`).
- Moved the meta block to the end of the file.
- Improved update.sh with `GITHUB_TOKEN` support for API rate-limiting.
- Added an explicit throw for unsupported systems and refined the desktop categories.
- Switched to literal package names in URLs as requested.

Built successfully on `x86_64-linux`, `x86_64-darwin`, `aarch64-linux`, `aarch64-darwin`.
Used the app successfully on `x86_64-linux`.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.android-backup: migrate to pyproject, use tag
Date: Mon, 20 Jul 2026 20:37:05 +0000
Message-ID: <543930.rc3617386031@nixpkgs.nixlore.dev>
In-Reply-To: <543930.rc3617181872@nixpkgs.nixlore.dev>
References: <543930@nixpkgs.nixlore.dev> <543930.rc3617181872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543930#discussion_r3617386031
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/android-backup/default.nix b/pkgs/development/python-modules/android-backup/default.nix

Why not `enabledTestPaths = [ "android_backup/tests" ]`?

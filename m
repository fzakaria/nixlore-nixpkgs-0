From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide(java-users): clean callPackage overrides, by-name some
Date: Sun, 21 Sep 2025 19:25:14 +0000
Message-ID: <443954.rc2366359335@nixpkgs.nixlore.dev>
In-Reply-To: <443954.rc2361656894@nixpkgs.nixlore.dev>
References: <443954@nixpkgs.nixlore.dev> <443954.rc2361656894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443954#discussion_r2366359335
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pattypan/package.nix b/pkgs/by-name/pa/pattypan/package.nix

I'm a bit confused. This PR's aim is to reduce technical debt through cleanup. Could you be a bit more specific?

The migration to by-name, among other benefits like reducing the size of all-packages.nix, also allows non-committer maintainers to merge r-ryantm's version updates using NixOS-merge-bot without needing a committer to merge it.

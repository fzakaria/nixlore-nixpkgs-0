From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Mon, 12 Jan 2026 23:18:42 +0000
Message-ID: <479126.rc2684217265@nixpkgs.nixlore.dev>
In-Reply-To: <479126.patch.a7b37ea693a4@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev> <479126.patch.a7b37ea693a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#discussion_r2684217265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatcoll/db.nix b/pkgs/development/ada-modules/gnatcoll/db.nix

If you use the `finalAttrs` pattern, it will be easier to use `overrideAttrs` to override the version.

```suggestion
    rev = "v${finalAttrs.version}";
```

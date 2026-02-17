From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goconvey: fix build with Go 1.25+
Date: Tue, 17 Feb 2026 13:08:42 +0000
Message-ID: <490992.rc2816959917@nixpkgs.nixlore.dev>
In-Reply-To: <490992.patch.2dae73f7651d@nixpkgs.nixlore.dev>
References: <490992@nixpkgs.nixlore.dev> <490992.patch.2dae73f7651d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490992#discussion_r2816959917
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goconvey/package.nix b/pkgs/by-name/go/goconvey/package.nix

This URL isn't stable and returns a hash mismatch in CI: https://logs.ofborg.org/?key=nixos/nixpkgs.490992&attempt_id=7070b8fb-33a9-4633-853c-3b0aafc52cef

use something like https://github.com/smartystreets/goconvey/commit/a8d73b2e5380902ab6caa6716ad69c324f390a2d.patch to fetch the patch

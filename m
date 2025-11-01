From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Sat, 01 Nov 2025 14:11:41 +0000
Message-ID: <453976.rc2483739852@nixpkgs.nixlore.dev>
In-Reply-To: <453976.rc2483188085@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.rc2483188085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2483739852
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix

This is why I vendored it:

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Sat, 05 Sep 2026 15:12:54 +0000
Message-ID: <552662.rc3941040658@nixpkgs.nixlore.dev>
In-Reply-To: <552662.rc3940838651@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.rc3940838651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3941040658
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix

Added one test for `NIX_MIRRORS_${site}`, but I need to understand the desired behaviour for unknown sites first. I don't think we should be too strict on what we allow here (in principle we could check the mirror validity even at eval time, but that blocks ad-hoc mirrors with their env variables. May be useful for private mirrors?

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chickenPackages_4.egg2nix: set pname instead of name
Date: Tue, 03 Feb 2026 23:52:39 +0000
Message-ID: <486698.rc2761544636@nixpkgs.nixlore.dev>
In-Reply-To: <486698.patch.68703fc25345@nixpkgs.nixlore.dev>
References: <486698@nixpkgs.nixlore.dev> <486698.patch.68703fc25345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486698#discussion_r2761544636
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/4/eggDerivation.nix b/pkgs/development/compilers/chicken/4/eggDerivation.nix

Because of this prefix, `name` and `pname` don't match.   That seems like a bad idea.

From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparsePackages: init at 7.12.1
Date: Sun, 08 Mar 2026 01:35:13 +0000
Message-ID: <486083.rc2901082303@nixpkgs.nixlore.dev>
In-Reply-To: <486083.rc2900159580@nixpkgs.nixlore.dev>
References: <486083@nixpkgs.nixlore.dev> <486083.rc2900159580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486083#discussion_r2901082303
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/mk-suitesparse-derivation.nix b/pkgs/development/libraries/science/math/suitesparse/mk-suitesparse-derivation.nix

avoid pushd/popd contaminating output? as we have  
`nixLog "creating symlinks in ''${!outputDev:?}/include for backwards compat"` in the first line

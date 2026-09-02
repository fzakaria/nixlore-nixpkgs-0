From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 02 Sep 2026 02:55:03 +0000
Message-ID: <557896.rc3910298676@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3899841872@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3899841872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3910298676
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm2nix/swiftpm2nix.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpm2nix/swiftpm2nix.sh

I expanded the accepted version list. Comparing v6 to v7 as defined at https://github.com/swiftlang/swift-package-manager/blob/swift-6.2.4-RELEASE/Sources/Workspace/Workspace%2BState.swift, it doesn’t appear the v7 changes to `workspace-state.json` affect what swift2nix cares about (dependencies).

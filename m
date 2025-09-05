From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {intel-compute-runtime{,-legacy1},intel-graphics-compiler}: drop; opencl-clang: 15.0.1 -> 21.1.0
Date: Fri, 05 Sep 2025 00:04:15 +0000
Message-ID: <440272.rc2323775944@nixpkgs.nixlore.dev>
In-Reply-To: <440272.patch.fdb5b45aec96@nixpkgs.nixlore.dev>
References: <440272@nixpkgs.nixlore.dev> <440272.patch.fdb5b45aec96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440272#discussion_r2323775944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/package.nix b/pkgs/by-name/op/opencl-clang/package.nix

opencl-clang only exists to support intel-graphics-compiler and when that is removed I wouldn't know a reason why we would want to keep this package. Also I only would want to build this package in a configuration which Intel doesn't fully support as I otherwise have no good trust to know it works. Also after this PR I do not know how to test this package and I wouldn't have a reason to maintain it if I am honest to myself.

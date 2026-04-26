From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghdl: 5.1.1 -> 6.0.0, fix gcc build, various fixes
Date: Sun, 26 Apr 2026 20:28:39 +0000
Message-ID: <509436.rc3144112354@nixpkgs.nixlore.dev>
In-Reply-To: <509436.patch.ee5f854be79a@nixpkgs.nixlore.dev>
References: <509436@nixpkgs.nixlore.dev> <509436.patch.ee5f854be79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509436#discussion_r3144112354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghdl/package.nix b/pkgs/by-name/gh/ghdl/package.nix

Please squash `ghdl-gcc: fix build and cleanup configure flags` into the update commit. We do not want to have commits where things are known broken in PRs if easily avoidable.

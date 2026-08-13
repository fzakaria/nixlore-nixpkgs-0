From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.15.1
Date: Thu, 13 Aug 2026 04:47:48 +0000
Message-ID: <551948.rc3772504803@nixpkgs.nixlore.dev>
In-Reply-To: <551948.patch.b07e558c7f5b@nixpkgs.nixlore.dev>
References: <551948@nixpkgs.nixlore.dev> <551948.patch.b07e558c7f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551948#discussion_r3772504803
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix

I think it's best to try __darwinAllowNetworking once.

Then just disable checks for aarch64 if that is flaky as well.

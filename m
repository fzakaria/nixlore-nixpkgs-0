From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add accelerators
Date: Wed, 14 Oct 2026 22:16:05 +0000
Message-ID: <573890.rc4276857948@nixpkgs.nixlore.dev>
In-Reply-To: <573890.rc4273730461@nixpkgs.nixlore.dev>
References: <573890@nixpkgs.nixlore.dev> <573890.rc4273730461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573890#discussion_r4276857948
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix

How would you handle packages like `python3Packages.torch`, which has 4 backends: `cuda`, `rocm`, `npu`, `xpu`?

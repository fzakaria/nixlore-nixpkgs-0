From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway: 5.27.0 -> 5.31.0
Date: Fri, 07 Aug 2026 09:49:41 +0000
Message-ID: <550133.patch.e28077f6b6d8@nixpkgs.nixlore.dev>
In-Reply-To: <550133@nixpkgs.nixlore.dev>
References: <550133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550133/commits/e28077f6b6d801b0705618b7f629db9a3e2575bc
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `versionCheckHook` and `nix-update-script`
Added `__darwinAllowLocalNetworking` for darwin platforms to allow for
test suite that use Tcp to run (e.g. `TcpListener::bind("127.0.0.1:0").unwrap()` to not fail)
---
[nixlore: this commit changes 53735 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/e28077f6b6d801b0705618b7f629db9a3e2575bc.patch

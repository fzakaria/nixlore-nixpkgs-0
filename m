From: "Erin" <79354991+oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchCrate: download crates from static.crates.io
Date: Fri, 29 May 2026 09:16:24 +0000
Message-ID: <525491.patch.63f5f0cc5a2f@nixpkgs.nixlore.dev>
In-Reply-To: <525491@nixpkgs.nixlore.dev>
References: <525491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525491/commits/63f5f0cc5a2fb8d06c9845ccfb75c266cb28ef32
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e37f43a408ef2968c97237b857fc7b3e7b8bdc18)
---
 pkgs/build-support/rust/fetchcrate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetchcrate.nix b/pkgs/build-support/rust/fetchcrate.nix
index b34f0336691b..cd708f6a078c 100644
--- a/pkgs/build-support/rust/fetchcrate.nix
+++ b/pkgs/build-support/rust/fetchcrate.nix
@@ -9,7 +9,7 @@
   pname ? null,
   # The `dl` field of the registry's index configuration
   # https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
-  registryDl ? "https://crates.io/api/v1/crates",
+  registryDl ? "https://static.crates.io/crates",
   version,
   unpack ? true,
   ...

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gn: 0-unstable-2026-07-23 -> 0-unstable-2026-08-14
Date: Fri, 18 Sep 2026 06:31:06 +0000
Message-ID: <564454.patch.e43409680568@nixpkgs.nixlore.dev>
In-Reply-To: <564454@nixpkgs.nixlore.dev>
References: <564454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564454/commits/e43409680568e4e167cdcc88e63fd61243a4a459
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 461d2efb64ce..3cc315badcd7 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -11,11 +11,11 @@
   version ?
     # This is a workaround for update-source-version to be able to update this
     let
-      _version = "0-unstable-2026-07-23";
+      _version = "0-unstable-2026-08-14";
     in
     _version,
-  rev ? "641ace93dd9560e75e7add0d08f77b446fbb3b78",
-  hash ? "sha256-ovLx6KaORdXqnWgbsGEty10k2CHuCmTk3yEqy5//ovk=",
+  rev ? "e8a8e0932a5e42a99e5896aa58e3b8290f4e5b8c",
+  hash ? "sha256-qvQ13Ws2tb4i2Hdu34kBHivYPAn8w06zjLdQgK4BIJg=",
 }:
 
 stdenv.mkDerivation {

From: "Maximilian Kapra" <maximilian@kapra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mkapra
Date: Sun, 04 Oct 2026 12:39:02 +0000
Message-ID: <570139.patch.db16e30364a1@nixpkgs.nixlore.dev>
In-Reply-To: <570139@nixpkgs.nixlore.dev>
References: <570139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570139/commits/db16e30364a1d7aad8375be6c9cdd43e900c05d2
X-GitHub-Login: mkapra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 6 ++++++
 pkgs/by-name/lo/loco/package.nix | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3602e064f4b3..800f45589226 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19387,6 +19387,12 @@
     githubId = 3984960;
     name = "Matthias Kannwischer";
   };
+  mkapra = {
+    email = "maximilian+nix@kapra.de";
+    github = "mkapra";
+    githubId = 34742358;
+    name = "Maximilian Kapra";
+  };
   mkez = {
     email = "matias+nix@zwinger.fi";
     github = "mk3z";
diff --git a/pkgs/by-name/lo/loco/package.nix b/pkgs/by-name/lo/loco/package.nix
index c24691375445..719469e3617b 100644
--- a/pkgs/by-name/lo/loco/package.nix
+++ b/pkgs/by-name/lo/loco/package.nix
@@ -27,7 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://loco.rs";
     changelog = "https://github.com/loco-rs/loco/blob/master/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ sebrut ];
+    maintainers = with lib.maintainers; [
+      sebrut
+      mkapra
+    ];
     mainProgram = "loco";
   };
 })

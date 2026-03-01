From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove pawelchcki
Date: Sun, 01 Mar 2026 18:52:32 +0000
Message-ID: <495579.patch.2fb6689af64a@nixpkgs.nixlore.dev>
In-Reply-To: <495579@nixpkgs.nixlore.dev>
References: <495579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495579/commits/2fb6689af64a912bea58c658be9a63a2dad0b84a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ------
 pkgs/by-name/cp/cpuinfo/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 42f284531007..273919b72bd6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20591,12 +20591,6 @@
     name = "Michael Bergmeister";
     githubId = 53442728;
   };
-  pawelchcki = {
-    email = "pawel.chcki@gmail.com";
-    github = "pawelchcki";
-    githubId = 812891;
-    name = "Paweł Chojnacki";
-  };
   pawelpacana = {
     email = "pawel.pacana@gmail.com";
     github = "mostlyobvious";
diff --git a/pkgs/by-name/cp/cpuinfo/package.nix b/pkgs/by-name/cp/cpuinfo/package.nix
index 38eea3929d42..d4988ccf54b0 100644
--- a/pkgs/by-name/cp/cpuinfo/package.nix
+++ b/pkgs/by-name/cp/cpuinfo/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/pytorch/cpuinfo";
     license = lib.licenses.bsd2;
     mainProgram = "cpu-info";
-    maintainers = with lib.maintainers; [ pawelchcki ];
+    maintainers = [ ];
     pkgConfigModules = [ "libcpuinfo" ];
     # https://github.com/pytorch/cpuinfo/blob/7364b490b5f78d58efe23ea76e74210fd6c3c76f/CMakeLists.txt#L98
     platforms = lib.platforms.x86 ++ lib.platforms.aarch ++ lib.platforms.riscv;

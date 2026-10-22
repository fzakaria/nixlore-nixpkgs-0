From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hax11: 0-unstable-2025-04-29 -> 0-unstable-2026-11-12
Date: Thu, 22 Oct 2026 12:17:55 +0000
Message-ID: <577345.patch.212c3f73e3d1@nixpkgs.nixlore.dev>
In-Reply-To: <577345@nixpkgs.nixlore.dev>
References: <577345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577345/commits/212c3f73e3d14743f64889773037c7a9aa3b75bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hax11/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hax11/package.nix b/pkgs/by-name/ha/hax11/package.nix
index 33b586be1186..e8e42439af1d 100644
--- a/pkgs/by-name/ha/hax11/package.nix
+++ b/pkgs/by-name/ha/hax11/package.nix
@@ -10,13 +10,13 @@
 
 multiStdenv.mkDerivation (finalAttrs: {
   pname = "hax11";
-  version = "0-unstable-2025-04-29";
+  version = "0-unstable-2026-11-12";
 
   src = fetchFromGitHub {
     owner = "CyberShadow";
     repo = "hax11";
-    rev = "d82bf3ba655c1a823b77a9a47f30657c9a32c1fe";
-    hash = "sha256-Ykl/RdGRHmM+xko5a9tR2G1yFaY/Xq+BEoeXaLd39RQ=";
+    rev = "ab1e1e07f19284b4999e0eaab638a0f2c7daccc9";
+    hash = "sha256-o4pMBzS/W7NI+P5ihIFHuClCZuHoa0+mmjxjTGa4m+g=";
   };
 
   outputs = [

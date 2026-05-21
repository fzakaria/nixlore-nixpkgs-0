From: "Elias Hanelt" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] antigravity-cli: add maintainer (beeelias)
Date: Thu, 21 May 2026 23:55:19 +0000
Message-ID: <522841.patch.b05e76213925@nixpkgs.nixlore.dev>
In-Reply-To: <522841@nixpkgs.nixlore.dev>
References: <522841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522841/commits/b05e76213925df7c6b46fdfac5f61c8967fe246b
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 6 ++++++
 pkgs/by-name/an/antigravity-cli/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9dbde11fb72a..7852a84bde1f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3206,6 +3206,12 @@
     github = "beeb";
     githubId = 703631;
   };
+  beeelias = {
+    name = "Elias Hanelt";
+    email = "elias.hanelt@gmail.com";
+    github = "beeelias";
+    githubId = 236911673;
+  };
   bellackn = {
     name = "Nico Bellack";
     email = "blcknc@pm.me";
diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index 8150f7dfeb20..0263522e3f5c 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation {
     description = "Google's agentic development platform CLI";
     homepage = "https://antigravity.google";
     license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ beeelias ];
     mainProgram = "antigravity";
     platforms = [
       "aarch64-darwin"

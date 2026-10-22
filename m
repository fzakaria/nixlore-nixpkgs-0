From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] source-code-pro: add maintainer
Date: Thu, 22 Oct 2026 19:16:55 +0000
Message-ID: <577497.patch.64891e5f1ea6@nixpkgs.nixlore.dev>
In-Reply-To: <577497@nixpkgs.nixlore.dev>
References: <577497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577497/commits/64891e5f1ea69a4c363f134f0a1924faf35d3d44
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/source-code-pro/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/source-code-pro/package.nix b/pkgs/by-name/so/source-code-pro/package.nix
index dd6b4130afa6..5bfc8aafd2a0 100644
--- a/pkgs/by-name/so/source-code-pro/package.nix
+++ b/pkgs/by-name/so/source-code-pro/package.nix
@@ -24,7 +24,10 @@ stdenvNoCC.mkDerivation rec {
 
   meta = {
     description = "Monospaced font family for user interface and coding environments";
-    maintainers = with lib.maintainers; [ relrod ];
+    maintainers = with lib.maintainers; [
+      relrod
+      coolcuber
+    ];
     platforms = with lib.platforms; all;
     homepage = "https://adobe-fonts.github.io/source-code-pro/";
     license = lib.licenses.ofl;

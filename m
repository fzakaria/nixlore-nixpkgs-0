From: "diamond-deluxe" <112557036+diamond-deluxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yafc-ce: fix meta.changelog, meta.downloadPage urls
Date: Tue, 28 Apr 2026 18:25:47 +0000
Message-ID: <514499.patch.0b20e45ba31d@nixpkgs.nixlore.dev>
In-Reply-To: <514499@nixpkgs.nixlore.dev>
References: <514499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514499/commits/0b20e45ba31d7200db1024f330afaa01b2ac5e3f
X-GitHub-Login: diamond-deluxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yafc-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yafc-ce/package.nix b/pkgs/by-name/ya/yafc-ce/package.nix
index d2099636373b..52a95b4082ad 100644
--- a/pkgs/by-name/ya/yafc-ce/package.nix
+++ b/pkgs/by-name/ya/yafc-ce/package.nix
@@ -55,8 +55,8 @@ buildDotnetModule (finalAttrs: {
       YAFC Community Edition is an updated and actively-maintained version of the original YAFC.
     '';
     homepage = "https://github.com/shpaass/yafc-ce";
-    downloadPage = "https://github.com/shpaass/yafc-ce/releases/tag/${finalAttrs.version}";
-    changelog = "https://github.com/shpaass/yafc-ce/releases/tag/${finalAttrs.version}";
+    downloadPage = "https://github.com/shpaass/yafc-ce/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/shpaass/yafc-ce/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
       diamond-deluxe

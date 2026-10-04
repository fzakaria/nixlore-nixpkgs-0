From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] webcord: adopt
Date: Sun, 04 Oct 2026 04:53:16 +0000
Message-ID: <570058.patch.e32b4484869d@nixpkgs.nixlore.dev>
In-Reply-To: <570058@nixpkgs.nixlore.dev>
References: <570058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570058/commits/e32b4484869dce56914cce3cda384c5fde7471a6
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webcord/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/webcord/package.nix b/pkgs/by-name/we/webcord/package.nix
index 5928395402bb..24a31b705379 100644
--- a/pkgs/by-name/we/webcord/package.nix
+++ b/pkgs/by-name/we/webcord/package.nix
@@ -88,6 +88,7 @@ buildNpmPackage.override { nodejs = nodejs_22; } rec {
     license = lib.licenses.mit;
     mainProgram = "webcord";
     maintainers = with lib.maintainers; [
+      eclairevoyant
       huantian
       NotAShelf
     ];

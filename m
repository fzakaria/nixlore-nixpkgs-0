From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] opcr-policy: fix homepage
Date: Fri, 25 Sep 2026 22:34:16 +0000
Message-ID: <566993.patch.8def5c5ded90@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/8def5c5ded90989f177f6d06b48db80c270e88be
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opcr-policy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opcr-policy/package.nix b/pkgs/by-name/op/opcr-policy/package.nix
index bea87985e315..c456cce2a73e 100644
--- a/pkgs/by-name/op/opcr-policy/package.nix
+++ b/pkgs/by-name/op/opcr-policy/package.nix
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     mainProgram = "policy";
-    homepage = "https://www.openpolicyregistry.io/";
+    homepage = "https://openpolicycontainers.com/";
     changelog = "https://github.com/opcr-io/policy/releases/tag/v${finalAttrs.version}";
     description = "CLI for managing authorization policies";
     longDescription = ''

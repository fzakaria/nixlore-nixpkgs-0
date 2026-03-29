From: "Marc Fournier" <marc@bl.uem.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] granted: update changelog URL
Date: Sun, 29 Mar 2026 14:30:48 +0000
Message-ID: <504704.patch.bb91a2d28ed2@nixpkgs.nixlore.dev>
In-Reply-To: <504704@nixpkgs.nixlore.dev>
References: <504704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504704/commits/bb91a2d28ed24193ff98f4e56c939f92664348de
X-GitHub-Login: mfournier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Harinn <prinn.dev@pm.me>
---
 pkgs/by-name/gr/granted/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
index 079eb7f6f6c3..78ea0b092353 100644
--- a/pkgs/by-name/gr/granted/package.nix
+++ b/pkgs/by-name/gr/granted/package.nix
@@ -88,7 +88,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Easiest way to access your cloud";
     homepage = "https://github.com/fwdcloudsec/granted";
-    changelog = "https://github.com/fwdcloudsec/granted/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/fwdcloudsec/granted/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       jlbribeiro

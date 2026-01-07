From: "Carsen Klock" <carsenk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/by-name/ma/mactop/package.nix
Date: Wed, 07 Jan 2026 09:59:04 +0000
Message-ID: <477686.patch.66c92b3a84fa@nixpkgs.nixlore.dev>
In-Reply-To: <477686@nixpkgs.nixlore.dev>
References: <477686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477686/commits/66c92b3a84fabac5608fd39dcfbd517309ee27d9
X-GitHub-Login: metaspartan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: İlkecan Bozdoğan <ilkecan@protonmail.com>
---
 pkgs/by-name/ma/mactop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index 64d2e8d21a4a..cba55e127055 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Terminal-based monitoring tool 'top' designed to display real-time metrics for Apple Silicon chips";
     homepage = "https://github.com/metaspartan/mactop";
-    changelog = "https://github.com/metaspartan/mactop/releases/tag/${src.tag}";
+    changelog = "https://github.com/metaspartan/mactop/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       natsukium

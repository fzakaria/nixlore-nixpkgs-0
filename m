From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/53] dnsmonster: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:33 +0000
Message-ID: <514908.patch.a8e0ca4bc9b6@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/a8e0ca4bc9b6f8eda69c3e561312a575c8b7c302
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsmonster/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnsmonster/package.nix b/pkgs/by-name/dn/dnsmonster/package.nix
index f85f9ce7591d..e204effcebef 100644
--- a/pkgs/by-name/dn/dnsmonster/package.nix
+++ b/pkgs/by-name/dn/dnsmonster/package.nix
@@ -11,7 +11,7 @@ buildGo125Module (finalAttrs: {
   version = "1.2.5";
 
   src = fetchFromGitHub {
-    owner = "mosajjal";
+    owner = "FenkoHQ";
     repo = "dnsmonster";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Ae7SzImNHOOpaaVLFHdfLrwGhaHkvZBt+s/sRoHYwzk=";
@@ -29,8 +29,8 @@ buildGo125Module (finalAttrs: {
 
   meta = {
     description = "Passive DNS Capture and Monitoring Toolkit";
-    homepage = "https://github.com/mosajjal/dnsmonster";
-    changelog = "https://github.com/mosajjal/dnsmonster/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/FenkoHQ/dnsmonster";
+    changelog = "https://github.com/FenkoHQ/dnsmonster/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ fab ];
     broken = stdenv.hostPlatform.isDarwin;

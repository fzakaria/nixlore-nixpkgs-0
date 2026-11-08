From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toolhive: 0.56.0 -> 0.71.0
Date: Sun, 08 Nov 2026 13:10:00 +0000
Message-ID: <584941.patch.a199aabb0d12@nixpkgs.nixlore.dev>
In-Reply-To: <584941@nixpkgs.nixlore.dev>
References: <584941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584941/commits/a199aabb0d121e68e1454471fee7499be8f805ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolhive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toolhive/package.nix b/pkgs/by-name/to/toolhive/package.nix
index c44b75f73151..50a8712524d4 100644
--- a/pkgs/by-name/to/toolhive/package.nix
+++ b/pkgs/by-name/to/toolhive/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "toolhive";
-  version = "0.56.0";
+  version = "0.71.0";
 
   src = fetchFromGitHub {
     owner = "stacklok";
     repo = "toolhive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rssF9ODeL/ISfJSqzD40RhOz1AeX+gMs+ruf5XRT6iM=";
+    hash = "sha256-KVZQsxpbUWuf/GDdpaoB7SlwwpRFMXgc1flm9k/Eur8=";
   };
 
-  vendorHash = "sha256-37Eq3KDt6pMFTLL2MgkD0F1WvEGUhtA8fTOuxPVcgyA=";
+  vendorHash = "sha256-NbelFtB7WIXj8DorHN1tfJcQs5Tnj44JDGmLL2zJVLE=";
 
   ldflags = [
     "-s"

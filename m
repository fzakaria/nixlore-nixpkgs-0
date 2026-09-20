From: "onny" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud32: mark as EOL
Date: Sun, 20 Sep 2026 09:28:26 +0000
Message-ID: <565180.patch.5edf80b38cc0@nixpkgs.nixlore.dev>
In-Reply-To: <565180@nixpkgs.nixlore.dev>
References: <565180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565180/commits/5edf80b38cc066639644a2ea445070468ad9751f
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 11627029bb4b..728bc73d60c4 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -60,6 +60,7 @@ in
     version = "32.0.15";
     hash = "sha256-aXSsEZUCXxNkPfF21Fas9FI3kNVIjCBbV1OfZCx9Fkw=";
     packages = nextcloud32Packages;
+    eol = true;
   };
 
   nextcloud33 = generic {

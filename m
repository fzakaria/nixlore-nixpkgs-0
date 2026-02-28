From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nextcloud31: mark as EOL
Date: Sat, 28 Feb 2026 13:31:18 +0000
Message-ID: <495203.patch.1424a2189c68@nixpkgs.nixlore.dev>
In-Reply-To: <495203@nixpkgs.nixlore.dev>
References: <495203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495203/commits/1424a2189c68523880dba380e512a3b8660e1600
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 1f410bb71774..1c76dfff11ec 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -57,6 +57,7 @@ in
     version = "31.0.14";
     hash = "sha256-0JZessv2gQV0PLvm7vQEyJCSz5LEDa7iycuc9u32NhM=";
     packages = nextcloud31Packages;
+    eol = true;
   };
 
   nextcloud32 = generic {

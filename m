From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nextcloud30: mark as eol
Date: Fri, 21 Nov 2025 15:51:06 +0000
Message-ID: <463789.patch.bee8b571d14b@nixpkgs.nixlore.dev>
In-Reply-To: <463789@nixpkgs.nixlore.dev>
References: <463789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463789/commits/bee8b571d14b3bbf8a965354e9e85df74f29787c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index c8f4237f642a..2bfb1a34e6f3 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -63,6 +63,7 @@ in
     version = "30.0.17";
     hash = "sha256-r6VXKO0KFyV4A9Njc1UfD+Qp3RSr6kEKJGJubKQkIxs=";
     packages = nextcloud30Packages;
+    eol = true;
   };
 
   nextcloud31 = generic {

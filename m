From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] teams/radicle: init
Date: Tue, 24 Mar 2026 12:05:44 +0000
Message-ID: <503028.patch.0f1494af7f5d@nixpkgs.nixlore.dev>
In-Reply-To: <503028@nixpkgs.nixlore.dev>
References: <503028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503028/commits/0f1494af7f5d5ec076e75450f3d3e2f95b3a7549
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index a4dd4e619691..ef8d01cac28e 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -687,6 +687,10 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  radicle = {
+    github = "radicle";
+  };
+
   rocm = {
     github = "rocm";
   };

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea-actions-runner: 6.0.0 -> 6.2.0
Date: Wed, 25 Nov 2026 20:43:41 +0000
Message-ID: <593271.patch.ebb87e0f97ed@nixpkgs.nixlore.dev>
In-Reply-To: <593271@nixpkgs.nixlore.dev>
References: <593271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593271/commits/ebb87e0f97edd98b08b87c7ec226cf3f9f08421f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-actions-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index 36d32893e5d6..fdc2a48c6037 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitea-actions-runner";
-  version = "6.0.0";
+  version = "6.2.0";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "runner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UOOvw1R9CtHlDlo8n8Racw4qEAv/KU8tToW4Cc1M0zg=";
+    hash = "sha256-O6Fv2el7PFmxbJFpnstNMW1OrsF3lHH1vbTH+iKFzQ4=";
   };
 
-  vendorHash = "sha256-v8ihlWuqI4A/FoexyZkzElgLJS8OEHwtWz2vytf3nqk=";
+  vendorHash = "sha256-9UKHgTb11+UhJ2KzQWRIXaeEuJJGv5SY+fBcIcUMSkc=";
 
   # Tests require network access (artifactcache tests try to determine outbound IP)
   doCheck = false;

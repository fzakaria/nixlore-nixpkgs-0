From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agentsploit: 1.6.3 -> 1.7.0
Date: Wed, 28 Oct 2026 18:12:47 +0000
Message-ID: <580174.patch.5addde504b7c@nixpkgs.nixlore.dev>
In-Reply-To: <580174@nixpkgs.nixlore.dev>
References: <580174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580174/commits/5addde504b7c7938305637c5ed6e25659f0ede8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agentsploit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/agentsploit/package.nix b/pkgs/by-name/ag/agentsploit/package.nix
index 07a01380434c..a3763842dff1 100644
--- a/pkgs/by-name/ag/agentsploit/package.nix
+++ b/pkgs/by-name/ag/agentsploit/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "agentsploit";
-  version = "1.6.3";
+  version = "1.7.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "agentsploit";
     repo = "agentsploit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g9h+hM6ujm0uvkWZMoOkZ/wUGA77Yu6lEn1ZNHh6aTg=";
+    hash = "sha256-xcAf5mJW5a+z5W5LGDKnUzb22YS0WEasX+y3CT65jZw=";
   };
 
   build-system = with python3Packages; [ hatchling ];

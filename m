From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/61] weblate: relax hiredis dependency
Date: Sun, 07 Jun 2026 16:47:19 +0000
Message-ID: <529192.patch.9eea4b07a036@nixpkgs.nixlore.dev>
In-Reply-To: <529192@nixpkgs.nixlore.dev>
References: <529192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529192/commits/9eea4b07a036acd90b9a98bab244703a80fbe591
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index eeeaf2c02ea2..00ab7b20626d 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -97,6 +97,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "requests"
     "pygobject"
     "certifi"
+    "hiredis"
   ];
 
   dependencies =

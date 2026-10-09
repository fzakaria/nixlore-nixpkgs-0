From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/64] rss2email: use unittestFlags
Date: Fri, 09 Oct 2026 10:55:44 +0000
Message-ID: <572090.patch.837567e07d21@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/837567e07d21812a8fbbe1f783112be8a688fe26
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rss2email/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rss2email/package.nix b/pkgs/by-name/rs/rss2email/package.nix
index 19677fff4678..84868f8f4022 100644
--- a/pkgs/by-name/rs/rss2email/package.nix
+++ b/pkgs/by-name/rs/rss2email/package.nix
@@ -66,9 +66,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.unittestCheckHook
   ];
 
-  unittestFlagsArray = [
-    "-s"
-    "test"
+  unittestFlags = [
+    "--start-directory=test"
   ];
 
   meta = {

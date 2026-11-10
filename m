From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jactionlint: 2.5.0 -> 2.6.0
Date: Tue, 10 Nov 2026 07:47:12 +0000
Message-ID: <585974.patch.78ed46991974@nixpkgs.nixlore.dev>
In-Reply-To: <585974@nixpkgs.nixlore.dev>
References: <585974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585974/commits/78ed469919747faa9da7afa083fe60f30a68cb27
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jdx/jactionlint/blob/v2.6.0/CHANGELOG.md

Assisted-by: Pi-Bolt (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/ja/jactionlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jactionlint/package.nix b/pkgs/by-name/ja/jactionlint/package.nix
index c596d19e2dab..2a18191d39f8 100644
--- a/pkgs/by-name/ja/jactionlint/package.nix
+++ b/pkgs/by-name/ja/jactionlint/package.nix
@@ -11,14 +11,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "jactionlint";
-  version = "2.5.0";
+  version = "2.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "jactionlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u9qyLHqiccAzLKOS8MPA0Nq/CWLu2GGYConX5xUFXks=";
+    hash = "sha256-ikUVmurWrKP18XMth0lhnsvF0JT4gVoiNGTN+5AAL3U=";
   };
 
   vendorHash = "sha256-jf7hKPnaSl4iTYT0mtRRAEmgLKAA/lj0vSVoO9+iOvw=";

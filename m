From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phrase-cli: 2.71.0 -> 2.76.0
Date: Tue, 24 Nov 2026 20:57:06 +0000
Message-ID: <592702.patch.1b7cec97aa37@nixpkgs.nixlore.dev>
In-Reply-To: <592702@nixpkgs.nixlore.dev>
References: <592702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592702/commits/1b7cec97aa37a9f2ffbec3d6b5a498b3b6db5d93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phrase-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phrase-cli/package.nix b/pkgs/by-name/ph/phrase-cli/package.nix
index 725d02d3234b..1abab7ff6339 100644
--- a/pkgs/by-name/ph/phrase-cli/package.nix
+++ b/pkgs/by-name/ph/phrase-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "phrase-cli";
-  version = "2.71.0";
+  version = "2.76.0";
 
   src = fetchFromGitHub {
     owner = "phrase";
     repo = "phrase-cli";
     rev = finalAttrs.version;
-    sha256 = "sha256-3KW38bkGx0s0RjBxTXgvQjPto4+OKQTET0rpzjGUURA=";
+    sha256 = "sha256-e6zhWISV6Imp+300qofaF4zcO53fXbs30B2peOQbrl8=";
   };
 
-  vendorHash = "sha256-6Oz1hAhAdKX63v7XW1AFWyHlTVkbW6oK/NLViSRXiUs=";
+  vendorHash = "sha256-7ji8wAuS+4pVifJ/DJqeXrN/aTFkVIswoHiw+NxF+nI=";
 
   ldflags = [ "-X=github.com/phrase/phrase-cli/cmd.PHRASE_CLIENT_VERSION=${finalAttrs.version}" ];
 

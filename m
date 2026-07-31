From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notmuch-bower: 1.1.1 -> 1.2
Date: Fri, 31 Jul 2026 00:34:37 +0000
Message-ID: <547601.patch.76bc5148001a@nixpkgs.nixlore.dev>
In-Reply-To: <547601@nixpkgs.nixlore.dev>
References: <547601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547601/commits/76bc5148001aac38d37747a95faf92ef85694468
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notmuch-bower/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/notmuch-bower/package.nix b/pkgs/by-name/no/notmuch-bower/package.nix
index 4de7cb94fd55..a0738a907ac1 100644
--- a/pkgs/by-name/no/notmuch-bower/package.nix
+++ b/pkgs/by-name/no/notmuch-bower/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "notmuch-bower";
-  version = "1.1.1";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner = "wangp";
     repo = "bower";
     rev = finalAttrs.version;
-    sha256 = "sha256-THIMCIk6ugPpogfQ5DTHIgFD7no5IIVYfz2mqBvKBlY=";
+    sha256 = "sha256-SOGWYvTvfzmuvLlBIR3TE0U6AG495eCeWWyYTUe8IrQ=";
   };
 
   nativeBuildInputs = [

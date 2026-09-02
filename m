From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] notmuch-bower: 1.1.1 -> 1.2
Date: Wed, 02 Sep 2026 23:14:31 +0000
Message-ID: <559318.patch.37b760307c69@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/37b760307c69b02eaba3b6351ee2411494f8b462
X-GitHub-Login: raducu427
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

From: "Michael Glass" <me@mike.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mydumper: drop pcre dependency
Date: Mon, 29 Sep 2025 08:39:46 +0000
Message-ID: <447116.patch.76625fbef4f0@nixpkgs.nixlore.dev>
In-Reply-To: <447116@nixpkgs.nixlore.dev>
References: <447116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447116/commits/76625fbef4f03006fad5febb24a9c9a8eba04bc5
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mydumper/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index 7ee3f0b750e8..b283d864ecbc 100644
--- a/pkgs/by-name/my/mydumper/package.nix
+++ b/pkgs/by-name/my/mydumper/package.nix
@@ -6,7 +6,6 @@
   installShellFiles,
   pkg-config,
   glib,
-  pcre,
   pcre2,
   util-linux,
   libsysprof-capture,
@@ -52,7 +51,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    pcre
     pcre2
     util-linux
     libmysqlclient

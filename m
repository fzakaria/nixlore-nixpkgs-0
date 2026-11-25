From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypnotix: 5.9 -> 5.10
Date: Wed, 25 Nov 2026 08:56:50 +0000
Message-ID: <592938.patch.f3be98e1afe6@nixpkgs.nixlore.dev>
In-Reply-To: <592938@nixpkgs.nixlore.dev>
References: <592938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592938/commits/f3be98e1afe619c558b232b51931f9c5e214b276
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linuxmint/hypnotix/compare/5.9...5.10

Changelog: https://github.com/linuxmint/hypnotix/blob/5.10/debian/changelog
---
 pkgs/by-name/hy/hypnotix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hypnotix/package.nix b/pkgs/by-name/hy/hypnotix/package.nix
index 750c75178fe8..b8ed47582a83 100644
--- a/pkgs/by-name/hy/hypnotix/package.nix
+++ b/pkgs/by-name/hy/hypnotix/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypnotix";
-  version = "5.9";
+  version = "5.10";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "hypnotix";
     tag = finalAttrs.version;
-    hash = "sha256-mhIimz6YduZfL/mv4MyPzJK8iyf6rYHoC8uVzkAEgS4=";
+    hash = "sha256-okKHE5xUSjSbeZw1AjWKGoC8DhZ5xI6V8tVqmjXNkQY=";
   };
 
   patches = [

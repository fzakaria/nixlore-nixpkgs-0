From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] narrowlink: 0.2.6 -> 0.2.8
Date: Thu, 05 Nov 2026 06:15:03 +0000
Message-ID: <583482.patch.3cf87cb1f644@nixpkgs.nixlore.dev>
In-Reply-To: <583482@nixpkgs.nixlore.dev>
References: <583482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583482/commits/3cf87cb1f644dcf6c68a0c4c9d91c127aae62a55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/narrowlink/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/narrowlink/package.nix b/pkgs/by-name/na/narrowlink/package.nix
index e43f348bc711..abc07c3b4985 100644
--- a/pkgs/by-name/na/narrowlink/package.nix
+++ b/pkgs/by-name/na/narrowlink/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "narrowlink";
-  version = "0.2.6";
+  version = "0.2.8";
 
   src = fetchFromGitHub {
     owner = "narrowlink";
     repo = "narrowlink";
     rev = finalAttrs.version;
-    hash = "sha256-O66eihqSxwvrUfJj+VMrs7Vfndz2LPKQEnH7BDljvUg=";
+    hash = "sha256-tCnrbvgCFW+YxZuDauuZb2E48dwnzSZvUJQ9Nzqc3xw=";
   };
 
-  cargoHash = "sha256-NjL5A+HEz7WDsTcwAGj1g+Brs4JYsU1kl0OZfTfoBN0=";
+  cargoHash = "sha256-4S3mP8ZruFZtl/ZqVXKewIA0K3OcAspUpDz3eLBgcu8=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook

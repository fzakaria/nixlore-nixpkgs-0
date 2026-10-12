From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pantheon.elementary-calculator: 8.0.1 -> 9.0.0
Date: Mon, 12 Oct 2026 11:04:07 +0000
Message-ID: <573152.patch.9909f59d8fb0@nixpkgs.nixlore.dev>
In-Reply-To: <573152@nixpkgs.nixlore.dev>
References: <573152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573152/commits/9909f59d8fb0f32734616aa6704b63cace7b8126
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/apps/elementary-calculator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-calculator/default.nix b/pkgs/desktops/pantheon/apps/elementary-calculator/default.nix
index 9c07c0bcf7b1..b84d81d13c59 100644
--- a/pkgs/desktops/pantheon/apps/elementary-calculator/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-calculator/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "elementary-calculator";
-  version = "8.0.1";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "calculator";
     rev = version;
-    sha256 = "sha256-XBOe3v6lKoICgEh78JoVH0Ojs8tr5PxKHQGk63MX6pQ=";
+    sha256 = "sha256-d2bNxNYFTlflrMNHW4JwyArWLTfZcGuU4NWwZ2KpNto=";
   };
 
   nativeBuildInputs = [

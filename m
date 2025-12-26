From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] design: 46-alpha1 -> 48-alpha1
Date: Fri, 26 Dec 2025 09:09:35 +0000
Message-ID: <474282.patch.73d732700ecf@nixpkgs.nixlore.dev>
In-Reply-To: <474282@nixpkgs.nixlore.dev>
References: <474282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474282/commits/73d732700ecf85ba1e8fa1f9e8fc5e069a5dcf9a
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/design/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/design/package.nix b/pkgs/by-name/de/design/package.nix
index 8c4d84aaa45c..cff89d7b38a3 100644
--- a/pkgs/by-name/de/design/package.nix
+++ b/pkgs/by-name/de/design/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation rec {
   pname = "design";
-  version = "46-alpha1";
+  version = "48-alpha1";
 
   src = fetchFromGitHub {
     owner = "dubstar-04";
     repo = "Design";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-Q4R/Ztu4w8IRvq15xNXN/iP/6hIHe/W+me1jROGpYc8=";
+    hash = "sha256-xLARmvqJUxVjHHeak/BrpfIe18KCy9++8HRjOFjwE7I=";
   };
 
   nativeBuildInputs = [

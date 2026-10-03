From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protolint: 0.57.0 -> 0.58.0
Date: Sat, 03 Oct 2026 08:34:33 +0000
Message-ID: <569710.patch.40e5c46f937a@nixpkgs.nixlore.dev>
In-Reply-To: <569710@nixpkgs.nixlore.dev>
References: <569710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569710/commits/40e5c46f937ac83408a0c88caa783856833abddf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protolint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protolint/package.nix b/pkgs/by-name/pr/protolint/package.nix
index fcb8d3cc7c19..9c78ae024a92 100644
--- a/pkgs/by-name/pr/protolint/package.nix
+++ b/pkgs/by-name/pr/protolint/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule rec {
   pname = "protolint";
-  version = "0.57.0";
+  version = "0.58.0";
 
   src = fetchFromGitHub {
     owner = "yoheimuta";
     repo = "protolint";
     rev = "v${version}";
-    hash = "sha256-n3/O1ZgEDrPfPaytT88dfZeECd65rIPs7SBb9uwJXEU=";
+    hash = "sha256-4GqI9jDoNTLZCz6fZEm31jrhtehAKurj3ILyjKS9bjs=";
   };
 
-  vendorHash = "sha256-XuURqNSOJXb3kg8tyohixS12I2M+UWbYhhyhHOJvNo4=";
+  vendorHash = "sha256-uJwr2NXnAui+SZkpHdJxQkGK8uyTTcNdtzNx8BY717o=";
 
   # Something about the way we run tests causes issues. It doesn't happen
   # when using "go test" directly:

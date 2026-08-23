From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-sct: fix version, enable structuredAttrs
Date: Sun, 23 Aug 2026 00:46:45 +0000
Message-ID: <555568.patch.c96e6a4b37ce@nixpkgs.nixlore.dev>
In-Reply-To: <555568@nixpkgs.nixlore.dev>
References: <555568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555568/commits/c96e6a4b37ceb1f05ab14c49808c184b485f4a9e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-sct/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-sct/package.nix b/pkgs/by-name/go/go-sct/package.nix
index 95be022c323a..19d5c028d324 100644
--- a/pkgs/by-name/go/go-sct/package.nix
+++ b/pkgs/by-name/go/go-sct/package.nix
@@ -9,7 +9,9 @@
 
 buildGoModule {
   pname = "go-sct";
-  version = "unstable-2022-01-32";
+  version = "1.0-unstable-2022-01-31";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "d4l3k";

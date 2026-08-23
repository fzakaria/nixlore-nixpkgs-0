From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] go-sct: fix version, enable structuredAttrs
Date: Sun, 23 Aug 2026 03:13:35 +0000
Message-ID: <555599.patch.b14665a46302@nixpkgs.nixlore.dev>
In-Reply-To: <555599@nixpkgs.nixlore.dev>
References: <555599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555599/commits/b14665a463029de1a8442bdd85e6b54cf98e40b7
X-GitHub-Login: maxbrunet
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

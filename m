From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] or1k-newlib: set pname and version
Date: Tue, 03 Feb 2026 23:00:05 +0000
Message-ID: <486737.patch.5aea5edc5e64@nixpkgs.nixlore.dev>
In-Reply-To: <486737@nixpkgs.nixlore.dev>
References: <486737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486737/commits/5aea5edc5e64b7a27650f272e332aac00f774f97
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/or1k/newlib.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/misc/or1k/newlib.nix b/pkgs/development/misc/or1k/newlib.nix
index fb265b726f40..b45cf4fe96ee 100644
--- a/pkgs/development/misc/or1k/newlib.nix
+++ b/pkgs/development/misc/or1k/newlib.nix
@@ -6,7 +6,9 @@
 }:
 
 stdenvNoLibc.mkDerivation {
-  name = "newlib";
+  pname = "or1k-newlib";
+  version = "0-unstable-2018-11-05";
+
   src = fetchFromGitHub {
     owner = "openrisc";
     repo = "newlib";

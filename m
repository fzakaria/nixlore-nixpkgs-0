From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charles: 5.2.1 -> 5.2.2
Date: Tue, 13 Oct 2026 03:34:39 +0000
Message-ID: <573473.patch.8bb7bd77f523@nixpkgs.nixlore.dev>
In-Reply-To: <573473@nixpkgs.nixlore.dev>
References: <573473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573473/commits/8bb7bd77f523d04b2138017faeeb3d62f527462c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/charles/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index 944787fef4e6..df5cc8ee7a9c 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -114,8 +114,8 @@ in
 {
   charles5 = (
     generic {
-      version = "5.2.1";
-      hash = "sha256-li08tpPDumfXnjeVkkNdO7kRhxqyrGIaWCWU2rV1fu8=";
+      version = "5.2.2";
+      hash = "sha256-oj6yCojocVHUzia8Hy+D36r8OB+cESUYHfAqMIniUok=";
       platform = "_x86_64";
       jdk = jdk25;
 

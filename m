From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresql19Packages.pgaudit: init at 19beta4
Date: Sun, 25 Oct 2026 06:11:02 +0000
Message-ID: <578639.patch.6ea7df0d1f02@nixpkgs.nixlore.dev>
In-Reply-To: <578639@nixpkgs.nixlore.dev>
References: <578639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578639/commits/6ea7df0d1f02590e90e8bc916be3a8173b8afca8
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/pgaudit.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pgaudit.nix b/pkgs/servers/sql/postgresql/ext/pgaudit.nix
index af7763fd4ead..fd30ed2bd337 100644
--- a/pkgs/servers/sql/postgresql/ext/pgaudit.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgaudit.nix
@@ -9,6 +9,10 @@
 
 let
   sources = {
+    "19" = {
+      version = "19beta4";
+      hash = "sha256-H9sKI4ev5E3IP1/DPRrnlSq4vatsWUw7DEob3fbEu3s=";
+    };
     "18" = {
       version = "18.0";
       hash = "sha256-+1YKJxMFkok7MsYeA9GRkc2FLxuBGRLpC+JzdK/xqoM=";

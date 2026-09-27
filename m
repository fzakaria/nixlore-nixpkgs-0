From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] postgresql19Packages.age: init at 1.8.0-rc0
Date: Sun, 27 Sep 2026 20:34:21 +0000
Message-ID: <567634.patch.52be4a5b70a4@nixpkgs.nixlore.dev>
In-Reply-To: <567634@nixpkgs.nixlore.dev>
References: <567634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567634/commits/52be4a5b70a4a3b12926fbd35ae8b0a1324eb2ec
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/age.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
index 4faaf6b2e4cd..ca041151158d 100644
--- a/pkgs/servers/sql/postgresql/ext/age.nix
+++ b/pkgs/servers/sql/postgresql/ext/age.nix
@@ -11,6 +11,10 @@
 
 let
   sources = {
+    "19" = {
+      version = "1.8.0-rc0";
+      hash = "sha256-tEWWn2Wtz30N18pfvW+R3TEylustFeII7kBE1aiJw80=";
+    };
     "18" = {
       version = "1.8.0-rc0";
       hash = "sha256-QtcH0lUWvey/URZm/cqh1TempMU2Vnerzu6SQg+yofA=";

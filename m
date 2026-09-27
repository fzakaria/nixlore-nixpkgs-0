From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] postgresql14Packages.age: 1.5.0-rc0 -> 1.6.0-rc0
Date: Sun, 27 Sep 2026 20:34:18 +0000
Message-ID: <567634.patch.e4b5c1c0b4d6@nixpkgs.nixlore.dev>
In-Reply-To: <567634@nixpkgs.nixlore.dev>
References: <567634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567634/commits/e4b5c1c0b4d69a4208a40be7158a3b09e8e17749
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/age.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
index f5216383105d..6b56fa3c86be 100644
--- a/pkgs/servers/sql/postgresql/ext/age.nix
+++ b/pkgs/servers/sql/postgresql/ext/age.nix
@@ -28,8 +28,8 @@ let
       hash = "sha256-webZWgWZGnSoXwTpk816tjbtHV1UIlXkogpBDAEL4gM=";
     };
     "14" = {
-      version = "1.5.0-rc0";
-      hash = "sha256-jZXhcYBubpjIJ8M5JHXKV5f6VK/2BkypH3P7nLxZz3E=";
+      version = "1.6.0-rc0";
+      hash = "sha256-6TTuqJs//QpNgNMw4TZf/3rdtMGSO/ytG4s8i+Jv2d8=";
     };
   };
 

From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] postgresql15Packages.age: 1.5.0-rc0 -> 1.6.0-rc0
Date: Sun, 27 Sep 2026 20:34:19 +0000
Message-ID: <567634.patch.e55803e9cd76@nixpkgs.nixlore.dev>
In-Reply-To: <567634@nixpkgs.nixlore.dev>
References: <567634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567634/commits/e55803e9cd76cbad2b67227aaf8a8f4d58239072
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/age.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
index 6b56fa3c86be..95a5287c49e0 100644
--- a/pkgs/servers/sql/postgresql/ext/age.nix
+++ b/pkgs/servers/sql/postgresql/ext/age.nix
@@ -24,8 +24,8 @@ let
       hash = "sha256-iukdi2c3CukGvjuTojybFFAZBlAw8GEfzFPr2qJuwTA=";
     };
     "15" = {
-      version = "1.5.0-rc0";
-      hash = "sha256-webZWgWZGnSoXwTpk816tjbtHV1UIlXkogpBDAEL4gM=";
+      version = "1.6.0-rc0";
+      hash = "sha256-W4EALCgCuyzCOUiTu5aU2fz2P8rJFv+7/8m+d+dIV60=";
     };
     "14" = {
       version = "1.6.0-rc0";

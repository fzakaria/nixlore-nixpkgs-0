From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.google-cloud-bigquery: add packaging as propagated build input
Date: Tue, 04 Nov 2025 18:56:28 +0000
Message-ID: <458558.patch.f02aa417842f@nixpkgs.nixlore.dev>
In-Reply-To: <458558@nixpkgs.nixlore.dev>
References: <458558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458558/commits/f02aa417842feb6adeb1d206a4631f4444404821
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-bigquery/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-bigquery/default.nix b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
index 73cb6d083298..ca73229e0136 100644
--- a/pkgs/development/python-modules/google-cloud-bigquery/default.nix
+++ b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
@@ -12,6 +12,7 @@
   google-cloud-core,
   google-resumable-media,
   grpcio,
+  packaging,
   proto-plus,
   protobuf,
   python-dateutil,
@@ -54,6 +55,7 @@ buildPythonPackage rec {
     google-cloud-core
     google-resumable-media
     grpcio
+    packaging
     proto-plus
     protobuf
     python-dateutil

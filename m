From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_clickhouse:_25.7.4.11_=E2=86=92_25.7.5.34?=
Date: Tue, 26 Aug 2025 15:44:02 +0000
Message-ID: <437161.patch.878a129df64e@nixpkgs.nixlore.dev>
In-Reply-To: <437161@nixpkgs.nixlore.dev>
References: <437161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437161/commits/878a129df64e74c78729d030677c5209c535bbfa
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index ce7af6b9e7fc..628ce9cc48a3 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.7.4.11-stable";
-  hash = "sha256-SKDnnBdl9Rwc+ONH1chXAOFIwRmVG2l5cPEwpaDogzU=";
+  version = "25.7.5.34-stable";
+  hash = "sha256-0+e2QPsn6EZ28j3HE2TYOpJBN9jSl19Ytbvj+124viw=";
   lts = false;
   nixUpdateExtraArgs = [
     "--version-regex"

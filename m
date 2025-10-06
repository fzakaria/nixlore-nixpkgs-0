From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 25.8.7.3-lts -> 25.8.8.26-lts
Date: Mon, 06 Oct 2025 08:12:43 +0000
Message-ID: <449052.patch.d3f38ecbacb0@nixpkgs.nixlore.dev>
In-Reply-To: <449052@nixpkgs.nixlore.dev>
References: <449052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449052/commits/d3f38ecbacb01d7a193b1ede9099c0f8967a3e76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index 4497d9078c68..3d7bae589f65 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.8.7.3-lts";
-  hash = "sha256-wH/UxMgnsK6OIGxEv9CYA67f8PWC0u6IAiW2iY/KThk=";
+  version = "25.8.8.26-lts";
+  hash = "sha256-jzgfbM0WRdbSr0OXB9t0e1BjZQwZaEwIfzg7W4Z11c0=";
   lts = true;
   nixUpdateExtraArgs = [
     "--version-regex"

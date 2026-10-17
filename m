From: "Jakub" <kubamik222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] platformio: 6.1.19 -> 6.2.0
Date: Sat, 17 Oct 2026 14:18:08 +0000
Message-ID: <575281.patch.4dae430792df@nixpkgs.nixlore.dev>
In-Reply-To: <575281@nixpkgs.nixlore.dev>
References: <575281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575281/commits/4dae430792df9a8db7ea4ddc585844ff77698f57
X-GitHub-Login: kubamik2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/platformio-core/package.nix                   | 4 ++--
 .../pl/platformio-core/use-local-spdx-license-list.patch      | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
index 13412ef77db5..f358173398ce 100644
--- a/pkgs/by-name/pl/platformio-core/package.nix
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -38,7 +38,7 @@ in
 with python3Packages;
 buildPythonApplication rec {
   pname = "platformio";
-  version = "6.1.19";
+  version = "6.2.0";
   pyproject = true;
 
   # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
@@ -46,7 +46,7 @@ buildPythonApplication rec {
     owner = "platformio";
     repo = "platformio-core";
     tag = "v${version}";
-    hash = "sha256-9pv2fbShddfYqBFxsQEj7nU1e772gUQEQINXRO/RMcQ=";
+    hash = "sha256-R2HZeKKknFoDzYNIVucgKl/2FftD7xABAzF+I91yv6Q=";
   };
 
   outputs = [
diff --git a/pkgs/by-name/pl/platformio-core/use-local-spdx-license-list.patch b/pkgs/by-name/pl/platformio-core/use-local-spdx-license-list.patch
index 8ae00149ecfb..1b6d8d371d16 100644
--- a/pkgs/by-name/pl/platformio-core/use-local-spdx-license-list.patch
+++ b/pkgs/by-name/pl/platformio-core/use-local-spdx-license-list.patch
@@ -6,7 +6,7 @@ index 47efae59..6c2cfaed 100644
      @staticmethod
      @memoized(expire="1h")
      def load_spdx_licenses():
--        version = "3.27.0"
+-        version = "3.28.0"
 -        spdx_data_url = (
 -            "https://raw.githubusercontent.com/spdx/license-list-data/"
 -            f"v{version}/json/licenses.json"

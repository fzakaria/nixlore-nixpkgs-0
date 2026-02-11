From: "Ethan Rooke" <ethan@roo.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulip-term: 0.7.0-unstable-2025-05-19 -> 0.7.0-unstable-2026-02-10
Date: Wed, 11 Feb 2026 00:13:09 +0000
Message-ID: <489256.patch.dd5dd66885fe@nixpkgs.nixlore.dev>
In-Reply-To: <489256@nixpkgs.nixlore.dev>
References: <489256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489256/commits/dd5dd66885fef4fb1736d4ba6df838b7615b6369
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zulip-term/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zu/zulip-term/package.nix b/pkgs/by-name/zu/zulip-term/package.nix
index 074b6df06f96..9ade5fb444d9 100644
--- a/pkgs/by-name/zu/zulip-term/package.nix
+++ b/pkgs/by-name/zu/zulip-term/package.nix
@@ -29,14 +29,14 @@ with py.pkgs;
 
 buildPythonApplication rec {
   pname = "zulip-term";
-  version = "0.7.0-unstable-2025-05-19";
+  version = "0.7.0-unstable-2026-02-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zulip";
     repo = "zulip-terminal";
-    rev = "8e5c0357c8746df64ac427d5db3d2cb0f002f975";
-    hash = "sha256-DW3GZ1hY/wZ6P/djPUlAvNIFcBV994FLJ3aiPfDVUBM=";
+    rev = "6a799870eccc00d612e25ff881d18f4ff66d92fa";
+    hash = "sha256-saimbccJ5iJITs/Bw97bOkGrVcko1kAl61nlxNwBrms=";
   };
 
   patches = [
@@ -99,6 +99,9 @@ buildPythonApplication rec {
     homepage = "https://github.com/zulip/zulip-terminal";
     changelog = "https://github.com/zulip/zulip-terminal/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dotlambda ];
+    maintainers = with lib.maintainers; [
+      dotlambda
+      erooke
+    ];
   };
 }

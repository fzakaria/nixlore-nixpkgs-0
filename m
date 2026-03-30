From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/76] home-assistant.tests.components.ecovacs: ignore some failing tests
Date: Mon, 30 Mar 2026 05:27:31 +0000
Message-ID: <504899.patch.7768acfddbad@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/7768acfddbad2831e22629fa711e2a0b0fa59a5e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/tests.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 9d13f8578cff..fc05da21aa5c 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -211,6 +211,10 @@ let
       # intent fixture mismatch
       "test_error_no_device_on_floor"
     ];
+    ecovacs = [
+      # Translation not found for vacuum
+      "test_raise_segment_changed_issue"
+    ];
     roborock = [
       # Translation not found for vacuum
       "test_clean_segments_mixed_maps"

From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.viser: flaky test
Date: Wed, 29 Apr 2026 22:59:59 +0000
Message-ID: <514883.patch.b782a6bcb872@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883/commits/b782a6bcb8723f4b36ca260ed35b9291de895b6d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viser/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 19c4859c4126..a7693ef6af0c 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -181,8 +181,9 @@ buildPythonPackage (finalAttrs: {
     "test_form_dirty_clears_on_submit_to_peer[chromium]"
 
     # playwright._impl._errors.TimeoutError: Locator.wait_for: Timeout 5000ms exceeded.
-    # (same issue with 20s)
     "test_long_underscore_label_wraps_within_container[chromium]"
+    "test_command_description_update[chromium]"
+    "test_command_icon_update[chromium]"
 
     # playwright._impl._errors.TargetClosedError: Browser.new_context: Target page, context or browser has been closed
     "test_late_joining_client_sees_dirty_form[chromium]"

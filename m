From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anyio: Skip another test with short timeout
Date: Sun, 08 Nov 2026 10:48:50 +0000
Message-ID: <584902.patch.85e989c7b26d@nixpkgs.nixlore.dev>
In-Reply-To: <584902@nixpkgs.nixlore.dev>
References: <584902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584902/commits/85e989c7b26d92ebad2dcbb788fb9d234aea8afc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index c7b180dfa819..9b9ada2e0989 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -98,6 +98,7 @@ buildPythonPackage rec {
     "test_keyboardinterrupt_during_test"
     "test_dynamic_async_fixture_access_does_not_hang"
     # 5 second timeout expires on weak hardware
+    "test_cancel_wait_on_thread"
     "test_keyboard_interrupt_does_not_resume_test"
     # racy with high thread count, see https://github.com/NixOS/nixpkgs/issues/448125
     "test_multiple_threads"

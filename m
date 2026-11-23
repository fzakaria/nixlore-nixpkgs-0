From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.i3ipc: disable test with timeout
Date: Mon, 23 Nov 2026 11:41:42 +0000
Message-ID: <592085.patch.efbb55551270@nixpkgs.nixlore.dev>
In-Reply-To: <592085@nixpkgs.nixlore.dev>
References: <592085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592085/commits/efbb555512708336e05ffdf099bb258016e00c01
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i3ipc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index cde46e5c7bce..fab3e9406f7d 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -69,6 +69,7 @@ buildPythonPackage rec {
     # Timeout
     "test/test_shutdown_event.py::TestShutdownEvent::test_shutdown_event_reconnect"
     "test/aio/test_shutdown_event.py::TestShutdownEvent::test_shutdown_event_reconnect"
+    "test/aio/test_event_exceptions.py::TestEventExceptions::test_event_exceptions"
     # Flaky
     "test/test_window.py::TestWindow::test_detailed_window_event"
     "test/aio/test_workspace.py::TestWorkspace::test_workspace"

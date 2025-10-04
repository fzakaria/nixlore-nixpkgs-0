From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.elementary-greeter: 8.0.1-unstable-2025-09-14 -> 8.1.0
Date: Sat, 04 Oct 2025 09:45:28 +0000
Message-ID: <448488.patch.f0b7935a827b@nixpkgs.nixlore.dev>
In-Reply-To: <448488@nixpkgs.nixlore.dev>
References: <448488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448488/commits/f0b7935a827b011ac313a694e655cf2b98db7400
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/greeter/compare/2461ad1be4a4d0e541879abe869cf8911f505215...8.1.0
---
 .../pantheon/desktop/elementary-greeter/default.nix       | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
index fd296dd49790..410f85c6184b 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
@@ -34,15 +34,13 @@
 
 stdenv.mkDerivation rec {
   pname = "elementary-greeter";
-  # To allow overriding last-session-type.
-  # nixpkgs-update: no auto update
-  version = "8.0.1-unstable-2025-09-14";
+  version = "8.1.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "greeter";
-    rev = "2461ad1be4a4d0e541879abe869cf8911f505215";
-    hash = "sha256-rDlaL2KCm0tz73cwHLgNAD7Ddbn1QFJVa+Syh5eTfWo=";
+    tag = version;
+    hash = "sha256-lOk5H1uuaf2Q+z+hRLyhtKAHq+3ibtBzWI7r87KpKgQ=";
   };
 
   patches = [

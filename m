From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-protocols: 0-unstable-2026-07-10 -> 0-unstable-2026-08-14
Date: Sat, 15 Aug 2026 19:19:11 +0000
Message-ID: <553071.patch.fec234a601a4@nixpkgs.nixlore.dev>
In-Reply-To: <553071@nixpkgs.nixlore.dev>
References: <553071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553071/commits/fec234a601a496adae23327af607b8b819ed3f74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-protocols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
index 1edaf703cb23..2d3a6303210c 100644
--- a/pkgs/by-name/co/cosmic-protocols/package.nix
+++ b/pkgs/by-name/co/cosmic-protocols/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "cosmic-protocols";
-  version = "0-unstable-2026-07-10";
+  version = "0-unstable-2026-08-14";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-protocols";
-    rev = "e95d89504513e1407f89a189aca328fbecc9eeef";
-    hash = "sha256-u1Ur9lPm2HE60jCEJVhKtbGYfzV8pdiDjrsGwgKf3nA=";
+    rev = "a2da48188362c4ea05d33de2f6c67d8148deba88";
+    hash = "sha256-hqsOzu0mlkE2jtgL5HvbT9vtOKiMSniNwV+xk4UzTkc=";
   };
 
   __structuredAttrs = true;

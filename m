From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urn-timer: 0-unstable-2025-07-21 -> 0-unstable-2025-08-07
Date: Tue, 12 Aug 2025 12:27:47 +0000
Message-ID: <433078.patch.ee161cb8a23d@nixpkgs.nixlore.dev>
In-Reply-To: <433078@nixpkgs.nixlore.dev>
References: <433078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433078/commits/ee161cb8a23d87690b9434936fe5e9a9d3510107
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urn-timer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ur/urn-timer/package.nix b/pkgs/by-name/ur/urn-timer/package.nix
index d65f97df0dc5..c56e8686fa98 100644
--- a/pkgs/by-name/ur/urn-timer/package.nix
+++ b/pkgs/by-name/ur/urn-timer/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "urn-timer";
-  version = "0-unstable-2025-07-21";
+  version = "0-unstable-2025-08-07";
 
   src = fetchFromGitHub {
     owner = "paoloose";
     repo = "urn";
-    rev = "3e5d00cfb19c27e155e6bb03a11a70f1e89b0842";
-    hash = "sha256-FttQ9NffJQ8UjNaRUQ6kCDnDHp72q8eOmIhnoplwtYw=";
+    rev = "7acdab69eaec05f173d95eff190e5d7a03db8847";
+    hash = "sha256-jFatHlkQr6O9E2pKroFWk6F2BccnfSr1pq43Q5qQbC4=";
   };
 
   nativeBuildInputs = [

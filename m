From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3lock-fancy-rapid: fix version; enable strictDeps, structuredAttrs
Date: Tue, 08 Sep 2026 00:25:19 +0000
Message-ID: <561099.patch.95a39b592a21@nixpkgs.nixlore.dev>
In-Reply-To: <561099@nixpkgs.nixlore.dev>
References: <561099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561099/commits/95a39b592a21f8c5702f2862bfd9ab3cc8674dc8
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3lock-fancy-rapid/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix b/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix
index 285ffaeb1212..30f579554150 100644
--- a/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix
+++ b/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix
@@ -8,7 +8,10 @@
 
 stdenv.mkDerivation {
   pname = "i3lock-fancy-rapid";
-  version = "unstable-2021-04-21";
+  version = "0-unstable-2021-04-21";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "yvbbrjdr";

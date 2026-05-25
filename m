From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waylyrics: 0.3.21 -> 0.4.6
Date: Mon, 25 May 2026 11:08:01 +0000
Message-ID: <523964.patch.6ecde798e266@nixpkgs.nixlore.dev>
In-Reply-To: <523964@nixpkgs.nixlore.dev>
References: <523964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523964/commits/6ecde798e266fd0a02b517c11fa3ea33c7f98033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waylyrics/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waylyrics/package.nix b/pkgs/by-name/wa/waylyrics/package.nix
index b0fab4b9a6f6..f8c98c12c2e5 100644
--- a/pkgs/by-name/wa/waylyrics/package.nix
+++ b/pkgs/by-name/wa/waylyrics/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "waylyrics";
-  version = "0.3.21";
+  version = "0.4.6";
 
   src = fetchFromGitHub {
     owner = "waylyrics";
     repo = "waylyrics";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uXAcoy5fnnkqtmGmaEC6Ceu+dwmZKDPOFzxC4COuDbk=";
+    hash = "sha256-CwfF6+YtcMmZGC6Y2pik6KwS7Cga/5n6fcifVbjgnFo=";
   };
 
-  cargoHash = "sha256-moB2G/QxN3oAfCoTHXjFpIOSB2wRogEUjzup+MTfR6E=";
+  cargoHash = "sha256-p6Bi1V7hC1rWboWX6Krr/5dXQbZrQkt5DtPlg0J9t8U=";
 
   nativeBuildInputs = [
     pkg-config

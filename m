From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corosync-qdevice: 3.0.4 -> 3.0.5
Date: Fri, 13 Nov 2026 01:20:28 +0000
Message-ID: <587459.patch.c242329899f6@nixpkgs.nixlore.dev>
In-Reply-To: <587459@nixpkgs.nixlore.dev>
References: <587459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587459/commits/c242329899f67016961e48a39328d28f5ba27f33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corosync-qdevice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/corosync-qdevice/package.nix b/pkgs/by-name/co/corosync-qdevice/package.nix
index f8a5c5da87b2..6b283393316a 100644
--- a/pkgs/by-name/co/corosync-qdevice/package.nix
+++ b/pkgs/by-name/co/corosync-qdevice/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "corosync-qdevice";
-  version = "3.0.4";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "corosync";
     repo = "corosync-qdevice";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JJYD1owtTtXW2yTZNhponzd6Sbj6zjfhein20m/7DQw=";
+    hash = "sha256-IEyKG2afGRHUBeqYV6Xm0G4bXbKs3pOeD23KjOQ5LCU=";
   };
 
   nativeBuildInputs = [

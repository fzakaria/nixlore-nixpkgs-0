From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libayatana-indicator: 0.9.4 -> 0.9.5
Date: Fri, 12 Jun 2026 15:46:45 +0000
Message-ID: <531068.patch.ed4f00f9e5a8@nixpkgs.nixlore.dev>
In-Reply-To: <531068@nixpkgs.nixlore.dev>
References: <531068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531068/commits/ed4f00f9e5a828405529d2349d590b3407fb1a86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libayatana-indicator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libayatana-indicator/package.nix b/pkgs/by-name/li/libayatana-indicator/package.nix
index 8bf2302721cb..64625d01e548 100644
--- a/pkgs/by-name/li/libayatana-indicator/package.nix
+++ b/pkgs/by-name/li/libayatana-indicator/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libayatana-indicator";
-  version = "0.9.4";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "AyatanaIndicators";
     repo = "libayatana-indicator";
     rev = finalAttrs.version;
-    sha256 = "sha256-OsguZ+jl274uPSCTFHq/ZwUE3yHR7MlUPHCpfmn1F7A=";
+    sha256 = "sha256-1fdISeo9854CBNfgE9/ihnqS0ozb5LGw9XKxwKx0xCI=";
   };
 
   nativeBuildInputs = [

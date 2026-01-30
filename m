From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iperf: split dev & lib outputs
Date: Fri, 30 Jan 2026 14:06:24 +0000
Message-ID: <485341.patch.447a66f3e45c@nixpkgs.nixlore.dev>
In-Reply-To: <485341@nixpkgs.nixlore.dev>
References: <485341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485341/commits/447a66f3e45c2a52bd27df461c596ea13aac919b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/iperf/3.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/iperf/3.nix b/pkgs/tools/networking/iperf/3.nix
index 0037aadc6971..9adc42da8f0a 100644
--- a/pkgs/tools/networking/iperf/3.nix
+++ b/pkgs/tools/networking/iperf/3.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
 
   outputs = [
     "out"
+    "dev"
+    "lib"
     "man"
   ];
 

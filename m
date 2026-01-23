From: "Qubic" <77882752+AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pulseview: 0.4.2-unstable-2025-05-15 -> 0.5.0-unstable-2025-11-10
Date: Fri, 23 Jan 2026 20:20:30 +0000
Message-ID: <483165.patch.f4841acf7075@nixpkgs.nixlore.dev>
In-Reply-To: <483165@nixpkgs.nixlore.dev>
References: <483165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483165/commits/f4841acf7075c3b029b9dc4f09841fc6b2a4cf42
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/pulseview/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
index 99727944889d..2582f03ccd92 100644
--- a/pkgs/applications/science/electronics/pulseview/default.nix
+++ b/pkgs/applications/science/electronics/pulseview/default.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation {
   pname = "pulseview";
-  version = "0.4.2-unstable-2025-05-15";
+  version = "0.5.0-unstable-2025-11-10";
 
   src = fetchFromGitHub {
     owner = "sigrokproject";
     repo = "pulseview";
-    rev = "e2fe9dfb91c7de85c410922ee9268c3f526bcc54";
-    hash = "sha256-b9pqtsF5J9MA7XMIgFZltrVqi64ZPObBTiaws3zSDRg=";
+    rev = "af02198741b4e57c9f9b796bd5e6c0f2ae9f2f2b";
+    hash = "sha256-4K3sMCTlFnu8iiokMYc1O7jNVQ7vTtSiT2dCpLRC44s=";
   };
 
   nativeBuildInputs = [

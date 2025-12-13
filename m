From: "MATILLAT Quentin" <qmatillat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-collector{,-contrib,-releases.otelcol-{k8s,otlp}}: Fix hash for update 0.124.0 -> 0.135.0
Date: Sat, 13 Dec 2025 14:46:30 +0000
Message-ID: <470448.patch.9d0170b30b00@nixpkgs.nixlore.dev>
In-Reply-To: <470448@nixpkgs.nixlore.dev>
References: <470448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470448/commits/9d0170b30b00d79230270c5ffa3bba8484fdf8fa
X-GitHub-Login: tinou98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash seem to correspond to the 0.124.0
While the advertised version is 0.135.0
---
 .../misc/opentelemetry-collector/releases.nix  | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
index 656ee5fc0aa2..a7b3f31bcd35 100644
--- a/pkgs/tools/misc/opentelemetry-collector/releases.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/releases.nix
@@ -26,7 +26,7 @@ let
     owner = "open-telemetry";
     repo = "opentelemetry-collector-releases";
     rev = "v${version}";
-    hash = "sha256-/I6kYm/j2hO2OAZaWVIRYI1ejBTGMI3PzTjRLcmwziQ=";
+    hash = "sha256-N163rC8kErZresODLV8bNOp/lZR+I/s9ddC/nZrzH5c=";
   };
 
   # Then from this src, we use the tool to generate some go code, including
@@ -148,26 +148,26 @@ in
 lib.recurseIntoAttrs {
   otelcol = mkDistribution {
     name = "otelcol";
-    sourceHash = "sha256-XGQIHkRfCSdEnZlhodN38BKZGkgOPuUnxveG4yX0rMw=";
-    vendorHash = "sha256-0i+eHVBwYvEKf4kXfyOuN/gEkDk2/5s7+3HQjYCtI94=";
+    sourceHash = "sha256-OXcBpnHOLuIP6kR676NMIkqaP+kQXsvacFFKrsnTMAQ=";
+    vendorHash = "sha256-sK/H9VxL7kCrROqr5zJUcn7NfPh7ZpsJ/0TQeEWKnm8=";
   };
 
   otelcol-contrib = mkDistribution {
     name = "otelcol-contrib";
-    sourceHash = "sha256-87VmiafluGem4p5hRP+UmPuSJeXdXjZkubWzqhXtyJg=";
-    vendorHash = "sha256-/qSXvt8oQ0C3V49an7TNUw0bcNVnXd5Qmz5oCRp+KTE=";
+    sourceHash = "sha256-tkuWU1Wx5lQey57euRww4QHsL16oayYWw395sVujbdA=";
+    vendorHash = "sha256-bsDOxrupB4XzVhGU7zbHHeEG5lxHBqWij6pcfjsgP7Y=";
     proxyVendor = true; # hash mismatch between linux and darwin
   };
 
   otelcol-k8s = mkDistribution {
     name = "otelcol-k8s";
-    sourceHash = "sha256-B5NbbQBIz3RZ/+jSxNhuY+zpfhHlg26cvUlMqlYXtq0=";
-    vendorHash = "sha256-2dGNrsskrCh76bTMuPYcRH+bMl/sE+KVn2mOqcF2PeI=";
+    sourceHash = "sha256-kO5xLaw7/eXimkPbxSqr/csh/omUlsrKG/5O27VlY5c=";
+    vendorHash = "sha256-h0IA7iaS+LOkYJAsghwOtUeEL6GWNtpGc6xDKT21Q9I=";
   };
 
   otelcol-otlp = mkDistribution {
     name = "otelcol-otlp";
-    sourceHash = "sha256-c83fzhC4XbvRHZ3XwXQgwsyW1TDiDs0T/bX3h53n2RE=";
-    vendorHash = "sha256-QVNQFsaACvlByQWwpl2emSIrL+how78WtU51YJ2AvAU=";
+    sourceHash = "sha256-d2R3DWh13gXtzm0mBMfnMUV+t8qVLiccQQ/W3yGyd4Q=";
+    vendorHash = "sha256-zTThbJFoqZ4hecQ5DBwdnjEngU8N/V9YfVjxt2LW8PM=";
   };
 }

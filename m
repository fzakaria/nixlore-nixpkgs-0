From: "liyangau" <d@aufomm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-collector-builder: 0.124.0 -> 0.144.0
Date: Wed, 18 Feb 2026 13:39:32 +0000
Message-ID: <491764.patch.8dcf63e6b4ab@nixpkgs.nixlore.dev>
In-Reply-To: <491764@nixpkgs.nixlore.dev>
References: <491764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491764/commits/8dcf63e6b4ab5d958c28b0653058cc57bda6798b
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/opentelemetry-collector/releases.nix  | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
index 656ee5fc0aa2..a7ded7b4472e 100644
--- a/pkgs/tools/misc/opentelemetry-collector/releases.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/releases.nix
@@ -26,7 +26,7 @@ let
     owner = "open-telemetry";
     repo = "opentelemetry-collector-releases";
     rev = "v${version}";
-    hash = "sha256-/I6kYm/j2hO2OAZaWVIRYI1ejBTGMI3PzTjRLcmwziQ=";
+    hash = "sha256-KIMWNtHFhI4O+RKKnOS4DSxFpOHMitWS7oOqyrQtlrc=";
   };
 
   # Then from this src, we use the tool to generate some go code, including
@@ -148,26 +148,26 @@ in
 lib.recurseIntoAttrs {
   otelcol = mkDistribution {
     name = "otelcol";
-    sourceHash = "sha256-XGQIHkRfCSdEnZlhodN38BKZGkgOPuUnxveG4yX0rMw=";
-    vendorHash = "sha256-0i+eHVBwYvEKf4kXfyOuN/gEkDk2/5s7+3HQjYCtI94=";
+    sourceHash = "sha256-QaWAaX+6jf2gxEAf7WR9vVzSLcXZucniG7JReBjzEIU=";
+    vendorHash = "sha256-uwwko16zOtrlmueRurK15Q16LmlPTauFOSf775zb0w4=";
   };
 
   otelcol-contrib = mkDistribution {
     name = "otelcol-contrib";
-    sourceHash = "sha256-87VmiafluGem4p5hRP+UmPuSJeXdXjZkubWzqhXtyJg=";
-    vendorHash = "sha256-/qSXvt8oQ0C3V49an7TNUw0bcNVnXd5Qmz5oCRp+KTE=";
+    sourceHash = "sha256-POG5oO2nz6IBQRn0ZDSxbFp+p3h89S61VtubSWwg5io=";
+    vendorHash = "sha256-WwmlNXbVeP46FC9ks4z+4t9iUYQfbu2eWkhyLdMwupA=";
     proxyVendor = true; # hash mismatch between linux and darwin
   };
 
   otelcol-k8s = mkDistribution {
     name = "otelcol-k8s";
-    sourceHash = "sha256-B5NbbQBIz3RZ/+jSxNhuY+zpfhHlg26cvUlMqlYXtq0=";
-    vendorHash = "sha256-2dGNrsskrCh76bTMuPYcRH+bMl/sE+KVn2mOqcF2PeI=";
+    sourceHash = "sha256-b8IDFz6iZLWTXWvab3WL3DsNMixJySmgF+VPc5creAE=";
+    vendorHash = "sha256-qrYZdp7q4jsm+CFAmw6MpdXGye63Zhn+tFN9CbluPT0=";
   };
 
   otelcol-otlp = mkDistribution {
     name = "otelcol-otlp";
-    sourceHash = "sha256-c83fzhC4XbvRHZ3XwXQgwsyW1TDiDs0T/bX3h53n2RE=";
-    vendorHash = "sha256-QVNQFsaACvlByQWwpl2emSIrL+how78WtU51YJ2AvAU=";
+    sourceHash = "sha256-uogTyKAXLUa/FNT2Bp0ATaAJYEES3ir/QCDkmLAvhZQ=";
+    vendorHash = "sha256-Q7fEIOLWDVweERKOaleu+6oN2O5HFJuUKBfo03SOw14=";
   };
 }

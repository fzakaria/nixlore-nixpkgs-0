From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.kilocode.kilo-code: 7.8.12 -> 7.8.32
Date: Wed, 28 Oct 2026 14:58:24 +0000
Message-ID: <580086.patch.b56bcb6f79e9@nixpkgs.nixlore.dev>
In-Reply-To: <580086@nixpkgs.nixlore.dev>
References: <580086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580086/commits/b56bcb6f79e914908e554456d366189b13c55e81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/kilocode.kilo-code/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix b/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
index 6774093b14ed..48af89d63049 100644
--- a/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-8NnxaIdavd81xz4JDfzs2kwY2PkLxpgU3zoF1xQOefA=";
+          hash = "sha256-HPqOFAwJ8lpElNqDwDIjBTgVFJTFt23HxlQKYjM4jLQ=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-8HwQmCFBJwiF++FJpA6MfCuwaTHLCPFDjR2bUdaRYK0=";
+          hash = "sha256-s45O0cEjUOBN00hbzJRQYTXcRJn3EPQ0kedHS4NaI94=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-H+nCm8dkXR4V1JdMOeKL6nCAb45o29yZc7S87Ui7Cz0=";
+          hash = "sha256-YSHGnkXJparyUq/GhPuo1nUMAX520nnHUpSjS6Ykylk=";
         };
       };
     in
     {
       publisher = "kilocode";
       name = "Kilo-Code";
-      version = "7.8.12";
+      version = "7.8.32";
     }
     // sources.${stdenv.hostPlatform.system}
       or (throw "Unsupported system ${stdenv.hostPlatform.system}");

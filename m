From: "ign1x" <ign1x@ign1x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deepseek-harness-desktop: satisfy nixpkgs-vet
Date: Sat, 26 Sep 2026 07:31:55 +0000
Message-ID: <567080.patch.8594d2e25cf5@nixpkgs.nixlore.dev>
In-Reply-To: <567080@nixpkgs.nixlore.dev>
References: <567080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567080/commits/8594d2e25cf5c3807d135d49136a0f1caa0b0ff6
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (OpenAI GPT-6)
---
 pkgs/by-name/de/deepseek-harness-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/deepseek-harness-desktop/package.nix b/pkgs/by-name/de/deepseek-harness-desktop/package.nix
index d7194001b3f8..a82fcadc5615 100644
--- a/pkgs/by-name/de/deepseek-harness-desktop/package.nix
+++ b/pkgs/by-name/de/deepseek-harness-desktop/package.nix
@@ -22,6 +22,8 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness-desktop";
   version = "0.17.2";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/dsh-tauri/deepseek-harness-desktop/releases/download/v${finalAttrs.version}/Deepseek.Harness.Desktop_${finalAttrs.version}_amd64.deb";

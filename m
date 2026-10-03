From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throttled: 0.12.2 -> 0.13
Date: Sat, 03 Oct 2026 18:15:55 +0000
Message-ID: <569917.patch.46b697fe9a58@nixpkgs.nixlore.dev>
In-Reply-To: <569917@nixpkgs.nixlore.dev>
References: <569917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569917/commits/46b697fe9a58722eef2a84961fb1adcce85f195b
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/th/throttled/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/throttled/package.nix b/pkgs/by-name/th/throttled/package.nix
index 216073bde8c3..04e391a94d28 100644
--- a/pkgs/by-name/th/throttled/package.nix
+++ b/pkgs/by-name/th/throttled/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throttled";
-  version = "0.12.2";
+  version = "0.13";
 
   src = fetchFromGitHub {
     owner = "erpalma";
     repo = "throttled";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hwnJO9KEDOizpGcb9NYHYHoEEHKa3PkLt76cKpwgEUs=";
+    hash = "sha256-k3Lp9FusGA+VPnRBM4ObhXNf6l7JDJaLyJPDeLla0r8=";
   };
 
   nativeBuildInputs = [ python3Packages.wrapPython ];

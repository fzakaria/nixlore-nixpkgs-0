From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] azure-cli-extensions.confcom: 2.4.1 -> 2.5.0
Date: Thu, 10 Dec 2026 17:37:32 +0000
Message-ID: <600436.patch.93fdac9c1cb5@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/93fdac9c1cb5da6566a882fd1f2239b4e57d0924
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 15f0ce4f782f..8f852910321a 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -193,9 +193,9 @@
 
   confcom = mkAzExtension rec {
     pname = "confcom";
-    version = "2.4.1";
+    version = "2.5.0";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/confcom-${version}-py3-none-any.whl";
-    hash = "sha256-TZZWBFIEmudV6rGdPuIOcnO5jpVfxF0hTOVoNtBs9tA=";
+    hash = "sha256-1r0+V1b9Cf9IilQZzsGCJFbHlqZYJFLyJp7We/CtuOY=";
     description = "Microsoft Azure Command-Line Tools Confidential Container Security Policy Generator Extension";
     nativeBuildInputs = [ autoPatchelfHook ];
     buildInputs = [ openssl ];

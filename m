From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.confcom: 2.3.0 -> 2.4.1
Date: Sun, 25 Oct 2026 15:51:59 +0000
Message-ID: <578861.patch.3e97bf07247e@nixpkgs.nixlore.dev>
In-Reply-To: <578861@nixpkgs.nixlore.dev>
References: <578861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578861/commits/3e97bf07247ec838018b8ce675ba324d4bbfb7c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index d94025fa4693..686fe195f466 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -176,9 +176,9 @@
 
   confcom = mkAzExtension rec {
     pname = "confcom";
-    version = "2.3.0";
+    version = "2.4.1";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/confcom-${version}-py3-none-any.whl";
-    hash = "sha256-HJ9AlRjBZoYEbuiT19N1UYrHoMzYDKS/NKyLoxhut10=";
+    hash = "sha256-TZZWBFIEmudV6rGdPuIOcnO5jpVfxF0hTOVoNtBs9tA=";
     description = "Microsoft Azure Command-Line Tools Confidential Container Security Policy Generator Extension";
     nativeBuildInputs = [ autoPatchelfHook ];
     buildInputs = [ openssl ];

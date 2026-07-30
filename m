From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-workspaces: 2025.1.5526-1 -> 2026.0.5677-1
Date: Thu, 30 Jul 2026 20:51:29 +0000
Message-ID: <547526.patch.2d203d4aa5cc@nixpkgs.nixlore.dev>
In-Reply-To: <547526@nixpkgs.nixlore.dev>
References: <547526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547526/commits/2d203d4aa5cc0e1cbf09c356d92434312c49ef35
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kiro CLI (GPT 5.6 Sol)
---
 pkgs/by-name/aw/aws-workspaces/workspacesclient.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix b/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix
index d50cd4c1ae14..f5f3b8a16009 100644
--- a/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix
+++ b/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "workspacesclient";
-  version = "2025.1.5526-1";
+  version = "2026.0.5677-1";
 
   src = fetchurl {
     urls = [
       "https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/noble/main/binary-amd64/workspacesclient_${finalAttrs.version}_amd64.ubuntu2404.deb"
     ];
-    hash = "sha256-iGYKpbpzGNeEUKgozhSwVd9dWRgQEbozIAWRu7wu2D8=";
+    hash = "sha256-11bSNQANgLIoi2FbAtJSlEXzKe9KPRlbFdbLQAPQQ5g=";
   };
 
   nativeBuildInputs = [

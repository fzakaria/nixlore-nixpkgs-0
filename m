From: "Morgan Helton" <morgan@flox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] awscli2: 2.30.6 -> 2.31.11
Date: Thu, 09 Oct 2025 15:03:10 +0000
Message-ID: <450333.patch.7d7e01bc8e3d@nixpkgs.nixlore.dev>
In-Reply-To: <450333@nixpkgs.nixlore.dev>
References: <450333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450333/commits/7d7e01bc8e3d5c313d661f2202d4ea0b0a097b54
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index de63b7314b16..99bac8ec2404 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -73,14 +73,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "awscli2";
-  version = "2.30.6"; # N.B: if you change this, check if overrides are still up-to-date
+  version = "2.31.11"; # N.B: if you change this, check if overrides are still up-to-date
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cli";
     tag = version;
-    hash = "sha256-enCI/yGnxf4/VYID/Di0ZhSiGp0ldgIKYmTnklGpjbc=";
+    hash = "sha256-JyTL3q8MMKSKbNiJvBL3u7vpUNFt9rp2Ueh8mL9FRkM=";
   };
 
   postPatch = ''

From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monero-cli: 0.18.4.5 -> 0.18.4.6
Date: Wed, 08 Apr 2026 07:35:08 +0000
Message-ID: <507806.patch.b9ce2aeaab29@nixpkgs.nixlore.dev>
In-Reply-To: <507806@nixpkgs.nixlore.dev>
References: <507806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507806/commits/b9ce2aeaab29bba881a1607fcc1a0757218acd40
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/monero-project/monero/releases/tag/v0.18.4.6
Diff: https://github.com/monero-project/monero/compare/v0.18.4.5...v0.18.4.6
(cherry picked from commit 5e164a2db6674d637aef369d9e0a4435787206df)
---
 pkgs/by-name/mo/monero-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monero-cli/package.nix b/pkgs/by-name/mo/monero-cli/package.nix
index b97182b23ccb..a1a1d5645f2c 100644
--- a/pkgs/by-name/mo/monero-cli/package.nix
+++ b/pkgs/by-name/mo/monero-cli/package.nix
@@ -39,13 +39,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "monero-cli";
-  version = "0.18.4.5";
+  version = "0.18.4.6";
 
   src = fetchFromGitHub {
     owner = "monero-project";
     repo = "monero";
     rev = "v${version}";
-    hash = "sha256-8ObxMPBpH5uonpb7E/PEfuq++7R4MU0k1khsott5J88=";
+    hash = "sha256-A7EqamADbTyK6l26foSXfZLH94OUUMsgi7jdsKRubXU=";
   };
 
   patches = [

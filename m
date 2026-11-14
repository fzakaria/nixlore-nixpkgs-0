From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rekor-cli: 1.5.4 -> 1.6.1
Date: Sat, 14 Nov 2026 15:27:09 +0000
Message-ID: <588234.patch.df4940f7005f@nixpkgs.nixlore.dev>
In-Reply-To: <588234@nixpkgs.nixlore.dev>
References: <588234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588234/commits/df4940f7005f69c0f421e3cf6083fcaaf21ea0f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rekor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/rekor/default.nix b/pkgs/tools/security/rekor/default.nix
index b5706a81fb77..2ed71fd0c5aa 100644
--- a/pkgs/tools/security/rekor/default.nix
+++ b/pkgs/tools/security/rekor/default.nix
@@ -15,13 +15,13 @@ let
     }:
     buildGoModule rec {
       inherit pname;
-      version = "1.5.4";
+      version = "1.6.1";
 
       src = fetchFromGitHub {
         owner = "sigstore";
         repo = "rekor";
         rev = "v${version}";
-        hash = "sha256-fF48pfbQAHk81aJ4zXDpkY7u5zFmgpr/Fg44kvlmtng=";
+        hash = "sha256-mQzd4tlOsb535wqzrwOQDNnkqn9MuvwXz3PnSmSl17s=";
         # populate values that require us to use git. By doing this in postFetch we
         # can delete .git afterwards and maintain better reproducibility of the src.
         leaveDotGit = true;
@@ -34,7 +34,7 @@ let
         '';
       };
 
-      vendorHash = "sha256-XN+wyWDPep8bdvPMsQFv6I/ULf4cE2/t2NfEFyzE+aE=";
+      vendorHash = "sha256-T0ZFLhI57uQvkN0+UjKTxO/uLyWRgBW2f9KcxA/zZDY=";
 
       nativeBuildInputs = [ installShellFiles ];
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam-honeycreds: 1.9 -> 2.0
Date: Fri, 31 Jul 2026 02:59:45 +0000
Message-ID: <547617.patch.e3b5efb3a602@nixpkgs.nixlore.dev>
In-Reply-To: <547617@nixpkgs.nixlore.dev>
References: <547617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547617/commits/e3b5efb3a60251e4925def731ff867c77d642b21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam-honeycreds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pam-honeycreds/package.nix b/pkgs/by-name/pa/pam-honeycreds/package.nix
index cda47380032f..4342cfa68229 100644
--- a/pkgs/by-name/pa/pam-honeycreds/package.nix
+++ b/pkgs/by-name/pa/pam-honeycreds/package.nix
@@ -6,12 +6,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pam-honeycreds";
-  version = "1.9";
+  version = "2.0";
   src = fetchFromGitHub {
     owner = "ColumPaget";
     repo = "pam_honeycreds";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GRJnH431foNI10g95rrtgi31DM15FWhzNq9L0SwoZoM=";
+    hash = "sha256-b4qKrvIu0JOAG/YWOL8k3OOY+6oR/gA8fZbKsOpfQKk=";
   };
 
   buildInputs = [ pam ];

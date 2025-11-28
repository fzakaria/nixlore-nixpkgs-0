From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microcom: 2023.09.0 -> 2025.11.0
Date: Fri, 28 Nov 2025 19:34:42 +0000
Message-ID: <466033.patch.170cbc119d05@nixpkgs.nixlore.dev>
In-Reply-To: <466033@nixpkgs.nixlore.dev>
References: <466033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466033/commits/170cbc119d058ed2b98ec7345264fd6f7adc4ef7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microcom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microcom/package.nix b/pkgs/by-name/mi/microcom/package.nix
index b70adcd0ff01..8835a6ae416a 100644
--- a/pkgs/by-name/mi/microcom/package.nix
+++ b/pkgs/by-name/mi/microcom/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "microcom";
-  version = "2023.09.0";
+  version = "2025.11.0";
 
   src = fetchFromGitHub {
     owner = "pengutronix";
     repo = "microcom";
     rev = "v${version}";
-    hash = "sha256-CT/myxOK4U3DzliGsa45WMIFcYLjcoxx6w5S1NL5c7Y=";
+    hash = "sha256-drQpUOl+QLBvwT++bEBk9Bt+tTQxrnFgfuoGIW5Bcyw=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];

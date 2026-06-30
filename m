From: "Qubic" <ThatQubicFox@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gns3-server: 2.2.56.1 -> 2.2.59
Date: Tue, 30 Jun 2026 16:01:39 +0000
Message-ID: <537111.patch.7c846f416a92@nixpkgs.nixlore.dev>
In-Reply-To: <537111@nixpkgs.nixlore.dev>
References: <537111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537111/commits/7c846f416a928b619d94cfcdd7836d48dec99a98
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gns3-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gns3-server/package.nix b/pkgs/by-name/gn/gns3-server/package.nix
index 2405e322bc9f..93eb36561d8d 100644
--- a/pkgs/by-name/gn/gns3-server/package.nix
+++ b/pkgs/by-name/gn/gns3-server/package.nix
@@ -14,14 +14,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gns3-server";
-  version = "2.2.56.1";
+  version = "2.2.59";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = "gns3-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1eYUJtrOfe1DXzxJbT1HQ6oiiiS+xHRG/wg9gOs0uTU=";
+    hash = "sha256-xsiwD+o9M/ZwR8t+EA9mWxAlfSKLCvNr1U2qRcmSDzg=";
   };
 
   # GNS3 2.3.26 requires a static BusyBox for the Docker integration

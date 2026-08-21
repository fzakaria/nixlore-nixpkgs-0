From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] afetch: added strictDeps, __structuredAttrs, and enableParallelBuilding
Date: Fri, 21 Aug 2026 09:51:56 +0000
Message-ID: <555004.patch.47ce4f13f794@nixpkgs.nixlore.dev>
In-Reply-To: <555004@nixpkgs.nixlore.dev>
References: <555004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555004/commits/47ce4f13f7943a0db5b9011a1b4cac77fa5c00d1
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/afetch/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/af/afetch/package.nix b/pkgs/by-name/af/afetch/package.nix
index aa145033dcdd..a268a0a04171 100644
--- a/pkgs/by-name/af/afetch/package.nix
+++ b/pkgs/by-name/af/afetch/package.nix
@@ -8,6 +8,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "afetch";
   version = "2.2.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
   src = fetchFromGitHub {
     owner = "13-CF";
     repo = "afetch";

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infracost: 0.10.46 -> 0.10.47
Date: Mon, 26 Oct 2026 06:42:37 +0000
Message-ID: <579102.patch.529d29b72a52@nixpkgs.nixlore.dev>
In-Reply-To: <579102@nixpkgs.nixlore.dev>
References: <579102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579102/commits/529d29b72a5228f083d1c52dd764c07a2e388f7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infracost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/infracost/package.nix b/pkgs/by-name/in/infracost/package.nix
index eeb4055d8f90..c70f85935bca 100644
--- a/pkgs/by-name/in/infracost/package.nix
+++ b/pkgs/by-name/in/infracost/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "infracost";
-  version = "0.10.46";
+  version = "0.10.47";
 
   src = fetchFromGitHub {
     owner = "infracost";
     rev = "v${finalAttrs.version}";
     repo = "infracost";
-    sha256 = "sha256-4a29Lu5ShQpM3TfCXh0rA5gtO22MyT6/G2y3C4F3iyo=";
+    sha256 = "sha256-qtUzAVu+sxe0/edHA64ru+SkOIWVxClwbN+AOdoZeic=";
   };
-  vendorHash = "sha256-4s6SAVgEmkwGvt08vsTw+qc0yFK+HtpCUkPkVUZzQUg=";
+  vendorHash = "sha256-HGm59prvLzPmjjLMTto8ziPb7I8jbOPoGzeRCUi+A2w=";
 
   ldflags = [
     "-s"

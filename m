From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.ovh: 1.1.0 -> 1.2.0
Date: Fri, 10 Apr 2026 12:11:10 +0000
Message-ID: <508588.patch.f926ef268918@nixpkgs.nixlore.dev>
In-Reply-To: <508588@nixpkgs.nixlore.dev>
References: <508588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508588/commits/f926ef268918b8df93b8dd12fe6e995b914f56be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/ovh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/ovh/package.nix b/pkgs/by-name/oc/octodns/providers/ovh/package.nix
index cd01f99c1ac2..225db07d061b 100644
--- a/pkgs/by-name/oc/octodns/providers/ovh/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/ovh/package.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "octodns-ovh";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-ovh";
     tag = "v${version}";
-    hash = "sha256-UbxOdpG099G9oKyweIMH5JTP0W0MpLmsOWgQYEFD8sQ=";
+    hash = "sha256-XNwrne+NTriByEmP9JGGWcymDT42lryWtSEcuGdJiXU=";
   };
 
   build-system = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdbctl: 1.4.10 -> 1.5.0
Date: Fri, 09 Oct 2026 08:43:16 +0000
Message-ID: <572059.patch.f522d1bf36e2@nixpkgs.nixlore.dev>
In-Reply-To: <572059@nixpkgs.nixlore.dev>
References: <572059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572059/commits/f522d1bf36e2e8d94171fe357fdb7f46e7272574
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37214034fb5bbb342ac2e012a0039c781f4a5127)
---
 pkgs/by-name/mm/mmdbctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mm/mmdbctl/package.nix b/pkgs/by-name/mm/mmdbctl/package.nix
index 2d7279701824..5e24fa92c581 100644
--- a/pkgs/by-name/mm/mmdbctl/package.nix
+++ b/pkgs/by-name/mm/mmdbctl/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule rec {
   pname = "mmdbctl";
-  version = "1.4.10";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "ipinfo";
     repo = "mmdbctl";
     tag = "mmdbctl-${version}";
-    hash = "sha256-s1HKPZmuEENBf5a40i0oTtzvPV3UjMhS/1ijc9WtzXo=";
+    hash = "sha256-trKOMoTZqzzwiFjxM0l7+/IZucTyESi2RQ7EmsPjlvE=";
   };
 
-  vendorHash = "sha256-f/FEMTOipss17uVhdvV3QKAmlHsmxnGWrz9csIs7ySk=";
+  vendorHash = "sha256-vWb0K79p6F2r/qUgVDh9BBaKix2VM6hv4sK9oHIrHT4=";
 
   ldflags = [
     "-s"

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdbinspect: 0.2.0 -> 2.0.0
Date: Wed, 12 Nov 2025 19:40:56 +0000
Message-ID: <461027.patch.1071b223bb4a@nixpkgs.nixlore.dev>
In-Reply-To: <461027@nixpkgs.nixlore.dev>
References: <461027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461027/commits/1071b223bb4ab497507541a30e0bd4508f1a71cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmdbinspect/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mm/mmdbinspect/package.nix b/pkgs/by-name/mm/mmdbinspect/package.nix
index 06a4b8505086..ede060b1a733 100644
--- a/pkgs/by-name/mm/mmdbinspect/package.nix
+++ b/pkgs/by-name/mm/mmdbinspect/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule rec {
   pname = "mmdbinspect";
-  version = "0.2.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "maxmind";
     repo = "mmdbinspect";
     tag = "v${version}";
-    hash = "sha256-PYn+NgJDZBP+9nIU0kxg9KYT0EV35omagspcsCpa9DM=";
+    hash = "sha256-3QEk8glTtUd1BACKNKNjli8cI8qsdGMeFb9fVVAbLSs=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-HNgofsfMsqXttnrNDIPgLHag+2hqQTREomcesWldpMo=";
+  vendorHash = "sha256-qQTllOx1GRKven+zItnU9Uf0l9HfRt5b6YkloJSrDKk=";
 
   ldflags = [
     "-s"

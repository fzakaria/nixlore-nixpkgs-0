From: "Sayuri Nekomiya" <bbh@awsl.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsmonster: 1.2.9 -> 1.2.5; re-syncing version from mosajjal/dnsmonster Issue: Version 1.2.9 has been removed from remote repository, causing failed build. Fix: The latest release version is now 1.2.5. Fixed by reverting the version.
Date: Sun, 08 Feb 2026 07:11:39 +0000
Message-ID: <488236.patch.d93536b55508@nixpkgs.nixlore.dev>
In-Reply-To: <488236@nixpkgs.nixlore.dev>
References: <488236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488236/commits/d93536b5550889d1c1ec3c7e54dba3ce36a126a1
X-GitHub-Login: YuriNek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsmonster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnsmonster/package.nix b/pkgs/by-name/dn/dnsmonster/package.nix
index 6589c7474daa..f38c77ed4072 100644
--- a/pkgs/by-name/dn/dnsmonster/package.nix
+++ b/pkgs/by-name/dn/dnsmonster/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dnsmonster";
-  version = "1.2.9";
+  version = "1.2.5";
 
   src = fetchFromGitHub {
     owner = "mosajjal";
     repo = "dnsmonster";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SDAD5OBactf0dynUmLgdrg+m0bZATh4wGW/NZ2gG+dI=";
+    hash = "sha256-Ae7SzImNHOOpaaVLFHdfLrwGhaHkvZBt+s/sRoHYwzk=";
   };
 
   vendorHash = "sha256-7rIBbaYr1dgC0ArcuwZelHKG5TLIQDV9JSBoYOcz+C0=";

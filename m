From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-bsf: 1.0.2 -> 1.0.4
Date: Thu, 13 Aug 2026 21:52:52 +0000
Message-ID: <552443.patch.21a8010955e0@nixpkgs.nixlore.dev>
In-Reply-To: <552443@nixpkgs.nixlore.dev>
References: <552443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552443/commits/21a8010955e00c6886eed64dc408db3d8d41f928
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-bsf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-bsf/package.nix b/pkgs/by-name/fr/free5gc-bsf/package.nix
index 40b491758aaa..c91f14d492bd 100644
--- a/pkgs/by-name/fr/free5gc-bsf/package.nix
+++ b/pkgs/by-name/fr/free5gc-bsf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-bsf";
-  version = "1.0.2";
+  version = "1.0.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "bsf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LIsLaAt3EZMUJBIVErFUP/DLrJnFhu+8WJMiKAgxUYE=";
+    hash = "sha256-W96T31iIGEuQqaTNqEtMxviPd054bpDNMXyfF+JlCb0=";
   };
 
-  vendorHash = "sha256-2T6Al3/Z7TCRIAk96ygT9LOe2hmqsyPfKuXqjW8LGig=";
+  vendorHash = "sha256-Xj3cwrAwtTM62SvLZ0Dq7KCBYdPRXuRPOo7+917+Rzk=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shuffledns: 1.1.0 -> 1.2.1
Date: Tue, 09 Dec 2025 14:54:17 +0000
Message-ID: <469311.patch.405f1ff95762@nixpkgs.nixlore.dev>
In-Reply-To: <469311@nixpkgs.nixlore.dev>
References: <469311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469311/commits/405f1ff95762da13ea40533ad924dd1b9e606b30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shuffledns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shuffledns/package.nix b/pkgs/by-name/sh/shuffledns/package.nix
index f6d5306c2481..3c6eca9d9541 100644
--- a/pkgs/by-name/sh/shuffledns/package.nix
+++ b/pkgs/by-name/sh/shuffledns/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "shuffledns";
-  version = "1.1.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "shuffledns";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wfHGIWdksfe0sNss4pLQ0ODh28u2kMuxAJh5C9Uiap4=";
+    hash = "sha256-hdlFmUfAKvBaFBIraOyLTuPbwykwIpqX5VzIPRP1lz8=";
   };
 
-  vendorHash = "sha256-A4Ssvc6UOvwezzdMa+nPkwyVT8j15+mTAAL+loeBcCo=";
+  vendorHash = "sha256-dWO/Dut4zwEkJfuBeXvE4Yx85hn0ufCPS9mV09gUrnc=";
 
   subPackages = [ "cmd/shuffledns" ];
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clouddrive2: 1.1.3 -> 1.2.1
Date: Wed, 02 Dec 2026 08:52:19 +0000
Message-ID: <596505.patch.90d9f9884751@nixpkgs.nixlore.dev>
In-Reply-To: <596505@nixpkgs.nixlore.dev>
References: <596505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596505/commits/90d9f9884751b853ba5549c2b185d035a29aa13c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clouddrive2/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clouddrive2/package.nix b/pkgs/by-name/cl/clouddrive2/package.nix
index 84328535d84b..0c569ae09d80 100644
--- a/pkgs/by-name/cl/clouddrive2/package.nix
+++ b/pkgs/by-name/cl/clouddrive2/package.nix
@@ -11,15 +11,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clouddrive2";
-  version = "1.1.3";
+  version = "1.2.1";
 
   src = fetchurl {
     url = "https://github.com/cloud-fs/cloud-fs.github.io/releases/download/v${finalAttrs.version}/clouddrive-2-${os}-${arch}-${finalAttrs.version}.tgz";
     hash =
       {
-        x86_64-linux = "sha256-sf8zXxwj9Ke0ILXx22SsPpUy6+ecj/A5JJYCoAXU1oE=";
-        aarch64-linux = "sha256-lNjZ4ESqpm1OWiyxXquiRHZk0vEuTi32d0KPFTK4bJk=";
-        aarch64-darwin = "sha256-kwWHEPewioz8kguvPN31WYqDoF7glea2Bdsk0lkf/do=";
+        x86_64-linux = "sha256-SCjQMgpn9+Xzfca++bT2Z2z5ZUC7yz8XQcjrZn46L08=";
+        aarch64-linux = "sha256-CgVEZB0EJlgS0sznX7W97LdtiiOuwM3eyxV5z19eBWA=";
+        aarch64-darwin = "sha256-m50JpiPPXh9lc198gd7BHotDCNoa9xO5jLT9hMt0lB4=";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
   };

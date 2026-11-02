From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia_110-bin: 1.10.12 -> 1.10.14
Date: Mon, 02 Nov 2026 08:47:45 +0000
Message-ID: <582143.patch.16dfff9e9805@nixpkgs.nixlore.dev>
In-Reply-To: <582143@nixpkgs.nixlore.dev>
References: <582143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582143/commits/16dfff9e9805e8bc0f7ee526e50ee03a4bddc6b9
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also drop the obsolete 1.10.12 curl version from knownVulnerabilities
---
 pkgs/development/compilers/julia/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 238e835734fa..384cb3ee4969 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -26,14 +26,14 @@ in
 {
   julia_110-bin = wrapJulia (
     callPackage (import ./generic-bin.nix {
-      version = "1.10.12";
+      version = "1.10.14";
       knownVulnerabilities = [
-        "Julia 1.10 vendors outdated security dependencies (MbedTLS 2.28.10, curl 8.4.0 in Julia 1.10.12, curl 8.7.1 in Julia 1.10.13). See https://julialang.org/downloads/."
+        "Julia 1.10 vendors outdated security dependencies (MbedTLS 2.28.10, curl 8.7.1). See https://julialang.org/downloads/."
       ];
       sha256 = {
-        x86_64-linux = "03dw4zykf09wnzc7mm8yv6k8hfb2pv0f090db34gyxlx6kz0vidh";
-        aarch64-linux = "18p5h0h00320rfc3yhjgp9z4f5xfgpzimphpzqmn8jbhjqhpn9fc";
-        aarch64-darwin = "0gvqmdnqgs2gv72zsnnppfhbsj7qynvimll9hm4nvm905bp2mcak";
+        x86_64-linux = "11kklq36yvmjxjn7d6qqm09ndn66mz9vscd9blh38khacsnrpmvg";
+        aarch64-linux = "1a340894g83q2kgvbkzlkz68r43lwd20jfrhbyinjq2abiy2gpbv";
+        aarch64-darwin = "1mamlr2irr0q2wndhmqrnkav4xlp7ig363r2xajglmn06f1cbw4a";
       };
     }) { }
   );

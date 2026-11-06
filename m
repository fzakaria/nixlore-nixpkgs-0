From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libplacebo: replace -> replace-fail
Date: Fri, 06 Nov 2026 07:25:08 +0000
Message-ID: <583898.patch.68f1ad65522e@nixpkgs.nixlore.dev>
In-Reply-To: <583898@nixpkgs.nixlore.dev>
References: <583898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583898/commits/68f1ad65522e0a05ddbc7287ebf865ba7bae3025
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libplacebo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libplacebo/package.nix b/pkgs/by-name/li/libplacebo/package.nix
index 79b0b9700f22..7e2e333cd319 100644
--- a/pkgs/by-name/li/libplacebo/package.nix
+++ b/pkgs/by-name/li/libplacebo/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace meson.build \
-      --replace 'python_env.append' '#'
+      --replace-fail 'python_env.append' '#'
   '';
 
   meta = {

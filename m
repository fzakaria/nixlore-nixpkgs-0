From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libplacebo_5: replace -> replace-fail
Date: Fri, 06 Nov 2026 07:25:09 +0000
Message-ID: <583898.patch.23c298425d5c@nixpkgs.nixlore.dev>
In-Reply-To: <583898@nixpkgs.nixlore.dev>
References: <583898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583898/commits/23c298425d5cb1a5efe0bcdc579571bf3b275aa2
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libplacebo_5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libplacebo_5/package.nix b/pkgs/by-name/li/libplacebo_5/package.nix
index 79b4daf6b438..dcd22d11f8d2 100644
--- a/pkgs/by-name/li/libplacebo_5/package.nix
+++ b/pkgs/by-name/li/libplacebo_5/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace meson.build \
-      --replace 'python_env.append' '#'
+      --replace-fail 'python_env.append' '#'
   '';
 
   meta = {

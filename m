From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginx-sso: 0.27.8 -> 0.27.9
Date: Fri, 30 Oct 2026 15:02:40 +0000
Message-ID: <581007.patch.459fae5151a4@nixpkgs.nixlore.dev>
In-Reply-To: <581007@nixpkgs.nixlore.dev>
References: <581007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581007/commits/459fae5151a4a08b8367c533dadf9889b9b2bcf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/nginx-sso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ng/nginx-sso/package.nix b/pkgs/by-name/ng/nginx-sso/package.nix
index 6156f0c741ca..68d3f9680d09 100644
--- a/pkgs/by-name/ng/nginx-sso/package.nix
+++ b/pkgs/by-name/ng/nginx-sso/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nginx-sso";
-  version = "0.27.8";
+  version = "0.27.9";
 
   src = fetchFromGitHub {
     owner = "Luzifer";
     repo = "nginx-sso";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ftmWCglX8ykWLg+51nKFa8kFtdipcVayey6HOUukyKA=";
+    hash = "sha256-XG+zy2QAUFRXHdMrIuaXUaVNyUfpNAJ0WhZuyO6b+H4=";
   };
 
-  vendorHash = "sha256-vULPJ/RQyxypsygQ5sUNwdhz9D2JyWrh4vC0JizOEkk=";
+  vendorHash = "sha256-RAOaYLf2SOBnyceMo6Da2BNpuWvjdweF5L9nRM392R8=";
 
   postInstall = ''
     mkdir -p $out/share

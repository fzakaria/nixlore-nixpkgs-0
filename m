From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx-sso: 0.27.7 -> 0.27.8
Date: Wed, 05 Aug 2026 10:16:15 +0000
Message-ID: <549481.patch.d8d24707722d@nixpkgs.nixlore.dev>
In-Reply-To: <549481@nixpkgs.nixlore.dev>
References: <549481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549481/commits/d8d24707722d8e0303dc9d4835e7e8133abdbe48
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27b4266029c90b718368f482eb60646145ed26e6)
---
 pkgs/by-name/ng/nginx-sso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ng/nginx-sso/package.nix b/pkgs/by-name/ng/nginx-sso/package.nix
index 81aaa337aeda..6156f0c741ca 100644
--- a/pkgs/by-name/ng/nginx-sso/package.nix
+++ b/pkgs/by-name/ng/nginx-sso/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nginx-sso";
-  version = "0.27.7";
+  version = "0.27.8";
 
   src = fetchFromGitHub {
     owner = "Luzifer";
     repo = "nginx-sso";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vGap7FjBISlvJeu+n70Rhqugi07uAnqHFKCV9cprpBA=";
+    hash = "sha256-ftmWCglX8ykWLg+51nKFa8kFtdipcVayey6HOUukyKA=";
   };
 
-  vendorHash = "sha256-1gP5arImDp9pjPMc5kdW/Fba4IjbHJBLi3FZlHcHe2s=";
+  vendorHash = "sha256-vULPJ/RQyxypsygQ5sUNwdhz9D2JyWrh4vC0JizOEkk=";
 
   postInstall = ''
     mkdir -p $out/share

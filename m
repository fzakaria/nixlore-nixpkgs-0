From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] in-formant: fix version date
Date: Fri, 07 Aug 2026 01:26:19 +0000
Message-ID: <550063.patch.579b172dd836@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/579b172dd836641a4095e971c2770ba53f484181
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/in-formant/in-formant/commit/e0606feecff70f0fd4226ff8f116e46817dd7462 was made at 2021-09-15
---
 pkgs/by-name/in/in-formant/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/in-formant/package.nix b/pkgs/by-name/in/in-formant/package.nix
index df102858fa98..83f5d1fde155 100644
--- a/pkgs/by-name/in/in-formant/package.nix
+++ b/pkgs/by-name/in/in-formant/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation {
   pname = "in-formant";
-  version = "unstable-2022-09-15";
+  version = "unstable-2021-09-15";
 
   src = fetchFromGitHub {
     owner = "in-formant";

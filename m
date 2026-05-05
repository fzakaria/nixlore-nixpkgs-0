From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/93] copyright-update: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:01 +0000
Message-ID: <516961.patch.0d228e563530@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/0d228e563530b3af6b783969ef95716e19cf87f3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyright-update/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/copyright-update/package.nix b/pkgs/by-name/co/copyright-update/package.nix
index 0ea30acf6339..ff8b1d52e9de 100644
--- a/pkgs/by-name/co/copyright-update/package.nix
+++ b/pkgs/by-name/co/copyright-update/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "2025.0404";
 
   src = fetchFromGitHub {
-    name = "${pname}-${version}-src";
+    name = "copyright-update-${version}-src";
     owner = "jaalto";
     repo = "project--copyright-update";
     rev = "release/${version}";

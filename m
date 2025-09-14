From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] akkoma: hardcode pname value
Date: Sun, 14 Sep 2025 15:06:12 +0000
Message-ID: <442924.patch.09d963e5482f@nixpkgs.nixlore.dev>
In-Reply-To: <442924@nixpkgs.nixlore.dev>
References: <442924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442924/commits/09d963e5482f1f4b6ca0b233bbaa47d90637690e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/akkoma/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ak/akkoma/package.nix b/pkgs/by-name/ak/akkoma/package.nix
index 22157be35fb4..42622e228edb 100644
--- a/pkgs/by-name/ak/akkoma/package.nix
+++ b/pkgs/by-name/ak/akkoma/package.nix
@@ -47,7 +47,7 @@ beamPackages.mixRelease rec {
   ];
 
   mixFodDeps = beamPackages.fetchMixDeps {
-    pname = "mix-deps-${pname}";
+    pname = "mix-deps-akkoma";
     inherit src version;
     hash = "sha256-DqSeMjom9UjgGjjfJomWCr7jQhXEkqVrDCvW3+pDtcQ=";
 

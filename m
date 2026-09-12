From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libcerf: enable tests
Date: Sat, 12 Sep 2026 13:37:13 +0000
Message-ID: <562594.patch.3d75b801197d@nixpkgs.nixlore.dev>
In-Reply-To: <562594@nixpkgs.nixlore.dev>
References: <562594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562594/commits/3d75b801197d074ab30ca9cb3662c9d3b4689db3
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcerf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libcerf/package.nix b/pkgs/by-name/li/libcerf/package.nix
index e8fa460e36f3..980a17422152 100644
--- a/pkgs/by-name/li/libcerf/package.nix
+++ b/pkgs/by-name/li/libcerf/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
+  doCheck = true;
+
   passthru = {
     tests = {
       inherit gnuplot;

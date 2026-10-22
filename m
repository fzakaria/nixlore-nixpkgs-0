From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddclient: enable structuredAttrs
Date: Thu, 22 Oct 2026 10:04:22 +0000
Message-ID: <577267.patch.10607bb0bad6@nixpkgs.nixlore.dev>
In-Reply-To: <577267@nixpkgs.nixlore.dev>
References: <577267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577267/commits/10607bb0bad6b6050f2c494730ebcf323380743a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddclient/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dd/ddclient/package.nix b/pkgs/by-name/dd/ddclient/package.nix
index 542486acf070..c180d68b65aa 100644
--- a/pkgs/by-name/dd/ddclient/package.nix
+++ b/pkgs/by-name/dd/ddclient/package.nix
@@ -56,6 +56,8 @@ perlPackages.buildPerlPackage rec {
   # TODO: run upstream tests
   doCheck = false;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Client for updating dynamic DNS service entries";
     homepage = "https://ddclient.net/";

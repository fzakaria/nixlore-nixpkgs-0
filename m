From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dolibarr: use structuredAttrs
Date: Tue, 06 Oct 2026 15:28:49 +0000
Message-ID: <570923.patch.629db0dbd7be@nixpkgs.nixlore.dev>
In-Reply-To: <570923@nixpkgs.nixlore.dev>
References: <570923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570923/commits/629db0dbd7be8c8a67243f23b163b8e4d38634c4
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolibarr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index cde82d958ce1..8583fdbfd8a6 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
   version = "24.0.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Dolibarr";
     repo = "dolibarr";

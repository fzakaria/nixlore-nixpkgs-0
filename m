From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] technitium-dns-server: 14.0.0 -> 14.0.1
Date: Mon, 10 Nov 2025 16:02:38 +0000
Message-ID: <460386.patch.a907157aec8d@nixpkgs.nixlore.dev>
In-Reply-To: <460386@nixpkgs.nixlore.dev>
References: <460386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460386/commits/a907157aec8d9d3a75922223fb872641a2c420ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/technitium-dns-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
index dcfe49aa3060..885e5b0514e4 100644
--- a/pkgs/by-name/te/technitium-dns-server/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server/package.nix
@@ -10,13 +10,13 @@
 }:
 buildDotnetModule rec {
   pname = "technitium-dns-server";
-  version = "14.0.0";
+  version = "14.0.1";
 
   src = fetchFromGitHub {
     owner = "TechnitiumSoftware";
     repo = "DnsServer";
     tag = "v${version}";
-    hash = "sha256-h7lcm9gKaCIPccg4Mxp78qSgygAuFyRPd1jPfmkoarU=";
+    hash = "sha256-wsQaMh5f0zyYvabDbVUoXyAWVZg5m3d01cF60Mp4hVs=";
     name = "${pname}-${version}";
   };
 

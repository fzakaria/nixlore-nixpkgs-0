From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lguf-brightness: fix invalid unstable version scheme
Date: Mon, 21 Sep 2026 15:00:55 +0000
Message-ID: <565573.patch.879dc6614f66@nixpkgs.nixlore.dev>
In-Reply-To: <565573@nixpkgs.nixlore.dev>
References: <565573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565573/commits/879dc6614f6627bbd18b2db02a9f8de8b7d38e1b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/lg/lguf-brightness/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lg/lguf-brightness/package.nix b/pkgs/by-name/lg/lguf-brightness/package.nix
index 1dcdcf634172..30079ad7fac7 100644
--- a/pkgs/by-name/lg/lguf-brightness/package.nix
+++ b/pkgs/by-name/lg/lguf-brightness/package.nix
@@ -10,7 +10,7 @@
 stdenv.mkDerivation {
   pname = "lguf-brightness";
 
-  version = "unstable-2018-02-11";
+  version = "0-unstable-2019-02-07";
 
   src = fetchFromGitHub {
     owner = "periklis";

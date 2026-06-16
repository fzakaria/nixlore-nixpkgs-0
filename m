From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioopenssl: remove __darwinAllowLocalNetworking + typo
Date: Tue, 16 Jun 2026 19:06:43 +0000
Message-ID: <532420.patch.63357e145434@nixpkgs.nixlore.dev>
In-Reply-To: <532420@nixpkgs.nixlore.dev>
References: <532420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532420/commits/63357e1454343a5a3ae0ef8bf11693050787ad47
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed for build to work on aarch64-darwin.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/aioopenssl/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioopenssl/default.nix b/pkgs/development/python-modules/aioopenssl/default.nix
index cb6336de2438..2079742d0e93 100644
--- a/pkgs/development/python-modules/aioopenssl/default.nix
+++ b/pkgs/development/python-modules/aioopenssl/default.nix
@@ -66,8 +66,6 @@ buildPythonPackage rec {
     "test_starttls"
   ];
 
-  __darwinAlowLocalNetworking = true;
-
   meta = {
     description = "TLS-capable transport using OpenSSL for asyncio";
     homepage = "https://github.com/horazont/aioopenssl";

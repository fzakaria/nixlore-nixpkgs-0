From: "Arena Agent" <agent@arena.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] btcpayserver: 2.4.1 -> 2.4.2
Date: Thu, 06 Aug 2026 06:10:07 +0000
Message-ID: <549757.patch.6df4aa64b3ae@nixpkgs.nixlore.dev>
In-Reply-To: <549757@nixpkgs.nixlore.dev>
References: <549757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549757/commits/6df4aa64b3ae36215c5951668712a552e848d310
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btcpayserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bt/btcpayserver/package.nix b/pkgs/by-name/bt/btcpayserver/package.nix
index afd1b3f9ae40..52126eec764e 100644
--- a/pkgs/by-name/bt/btcpayserver/package.nix
+++ b/pkgs/by-name/bt/btcpayserver/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "btcpayserver";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "btcpayserver";
     repo = "btcpayserver";
     tag = "v${version}";
-    hash = "sha256-79qWOCs1jdJ7cQa0CqbH3SIw4Ib7Nnw7FuBv+oOJf2o=";
+    hash = "sha256-4efp/uhEaCxfQ+oWKBK06dE3jm7bTf+GA0DP+tMCdLs=";
   };
 
   projectFile = "BTCPayServer/BTCPayServer.csproj";

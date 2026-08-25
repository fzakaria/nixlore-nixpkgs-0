From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcptrack: fix invalid unstable version scheme
Date: Tue, 25 Aug 2026 13:13:11 +0000
Message-ID: <556405.patch.0c38c2833a5d@nixpkgs.nixlore.dev>
In-Reply-To: <556405@nixpkgs.nixlore.dev>
References: <556405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556405/commits/0c38c2833a5d08347343122a855af3e3f3749d9d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/tc/tcptrack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcptrack/package.nix b/pkgs/by-name/tc/tcptrack/package.nix
index e50ff6c60c5f..c48e4c494b87 100644
--- a/pkgs/by-name/tc/tcptrack/package.nix
+++ b/pkgs/by-name/tc/tcptrack/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tcptrack";
-  version = "unstable-2017-04-29";
+  version = "1.4.3-unstable-2017-04-29";
 
   src = fetchFromGitHub {
     owner = "bchretien";

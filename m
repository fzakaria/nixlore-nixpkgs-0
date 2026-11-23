From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] bicep: convert dotnetTestFlags to a list
Date: Mon, 23 Nov 2026 08:54:15 +0000
Message-ID: <592026.patch.20b0efed78b4@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026/commits/20b0efed78b46c9f6a3d44ebc0cef36e55c7f154
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bicep/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
index 1fe9768a4296..ae31dbe23e3e 100644
--- a/pkgs/by-name/bi/bicep/package.nix
+++ b/pkgs/by-name/bi/bicep/package.nix
@@ -36,7 +36,7 @@ buildDotnetModule rec {
 
   doCheck = true;
 
-  dotnetTestFlags = "-p:UseAppHost=false";
+  dotnetTestFlags = [ "-p:UseAppHost=false" ];
 
   testProjectFile = "src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj";
 

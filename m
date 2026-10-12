From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pbm: 1.5.1 -> 1.5.2
Date: Mon, 12 Oct 2026 12:10:33 +0000
Message-ID: <573171.patch.9ff2dbdc1955@nixpkgs.nixlore.dev>
In-Reply-To: <573171@nixpkgs.nixlore.dev>
References: <573171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573171/commits/9ff2dbdc195581e8065162353aadb1873f4744f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pb/pbm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pb/pbm/package.nix b/pkgs/by-name/pb/pbm/package.nix
index eea34423e351..e6e5f50bd4a5 100644
--- a/pkgs/by-name/pb/pbm/package.nix
+++ b/pkgs/by-name/pb/pbm/package.nix
@@ -2,9 +2,9 @@
 
 buildDotnetGlobalTool {
   pname = "pbm";
-  version = "1.5.1";
+  version = "1.5.2";
 
-  nugetHash = "sha256-8H4qT1BMvLf3CogaEUF3mYJIeChQZH+xeZsGUlkePBQ=";
+  nugetHash = "sha256-bEx2jOfdqAQ8hVbwnjfT6UizNeVK9DUPbddiomBKdxs=";
 
   meta = {
     description = "CLI for managing Akka.NET applications and Akka.NET Clusters";

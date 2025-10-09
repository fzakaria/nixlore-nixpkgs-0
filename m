From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.ec2-metadata: update meta
Date: Thu, 09 Oct 2025 18:48:18 +0000
Message-ID: <450391.patch.2f4b6bf60414@nixpkgs.nixlore.dev>
In-Reply-To: <450391@nixpkgs.nixlore.dev>
References: <450391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450391/commits/2f4b6bf60414b846aea8c717a78c0ffd59e1f251
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ec2-metadata/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ec2-metadata/default.nix b/pkgs/development/python-modules/ec2-metadata/default.nix
index 4fef59816230..b162683da21e 100644
--- a/pkgs/development/python-modules/ec2-metadata/default.nix
+++ b/pkgs/development/python-modules/ec2-metadata/default.nix
@@ -35,8 +35,9 @@ buildPythonPackage rec {
   meta = {
     description = "Easy interface to query the EC2 metadata API, with caching";
     homepage = "https://pypi.org/project/ec2-metadata/";
+    changelog = "https://github.com/adamchainz/ec2-metadata/blob/${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers._9999years ];
+    maintainers = with lib.maintainers; [ _9999years ];
     mainProgram = "ec2-metadata";
   };
 }

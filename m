From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-cli: 3.54.2 -> 3.56.0
Date: Wed, 19 Aug 2026 22:57:27 +0000
Message-ID: <554507.patch.daca5b2edf89@nixpkgs.nixlore.dev>
In-Reply-To: <554507@nixpkgs.nixlore.dev>
References: <554507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554507/commits/daca5b2edf89050479429c54a51879982f559095
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildkite-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-cli/package.nix b/pkgs/by-name/bu/buildkite-cli/package.nix
index d9e28154027f..b9886e234403 100644
--- a/pkgs/by-name/bu/buildkite-cli/package.nix
+++ b/pkgs/by-name/bu/buildkite-cli/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "buildkite-cli";
-  version = "3.54.2";
+  version = "3.56.0";
 
   src = fetchFromGitHub {
     owner = "buildkite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VnahUKqJiGjnvBeTY+6CTZidGyH1betUyWQGVXl7reI=";
+    hash = "sha256-0uweV02iKO0YExDTgmBRSSusOEixeNH6J45u6H+r2Ws=";
   };
 
-  vendorHash = "sha256-ttEJqnImFRq7n03eGssx+oyhtVJ6xVst1yaZ2fhXgkc=";
+  vendorHash = "sha256-wALIpmkjlnFT1Z99YrT1DfXCkG2C9ThOfX/LuJMsr7Y=";
 
   ldflags = [
     "-s"

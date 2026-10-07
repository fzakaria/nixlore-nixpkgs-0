From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbot-with-plugins: passthrough meta
Date: Wed, 07 Oct 2026 16:04:02 +0000
Message-ID: <571385.patch.790a7a97d582@nixpkgs.nixlore.dev>
In-Reply-To: <571385@nixpkgs.nixlore.dev>
References: <571385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571385/commits/790a7a97d582e4c5a39da385c086448cef257b9e
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/buildbot/master.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/buildbot/master.nix b/pkgs/development/tools/continuous-integration/buildbot/master.nix
index 8be52f704a3c..8ad4ceb1d98b 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/master.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/master.nix
@@ -48,7 +48,7 @@ let
     plugins:
     buildPythonApplication rec {
       pname = "${buildbot.pname}-with-plugins";
-      inherit (buildbot) version;
+      inherit (buildbot) version meta;
       pyproject = false;
 
       dontUnpack = true;

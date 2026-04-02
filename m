From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nix fmt
Date: Thu, 02 Apr 2026 22:28:28 +0000
Message-ID: <506152.patch.a6547a6aef98@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/a6547a6aef98aae5c44327ebb18aa517ee141d98
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/source/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index a518f747df00..494d6980cb64 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -355,7 +355,7 @@ bazel.package {
       --jvm_flag=-Dbuild.number=${buildNumberMinor} \
       --jvm_flag=-Dintellij.build.target.os=current \
       --jvm_flag=-Dintellij.build.target.arch=current
-      
+
     mv out/*/artifacts/*-no-jbr.tar.gz $out
 
     runHook postInstall

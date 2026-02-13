From: "Rohit Singh" <Rohit1.Singh@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logstash: patch shebangs in vendor/jruby/bin
Date: Fri, 13 Feb 2026 13:20:11 +0000
Message-ID: <490113.patch.65912a7b1d1f@nixpkgs.nixlore.dev>
In-Reply-To: <490113@nixpkgs.nixlore.dev>
References: <490113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490113/commits/65912a7b1d1f377ed74a9be343d9c0b041aa8d3c
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/logstash/7.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/logstash/7.x.nix b/pkgs/tools/misc/logstash/7.x.nix
index c61f8d86ac5a..5b7b5acbe8ab 100644
--- a/pkgs/tools/misc/logstash/7.x.nix
+++ b/pkgs/tools/misc/logstash/7.x.nix
@@ -56,6 +56,7 @@ let
 
       patchShebangs $out/bin/logstash
       patchShebangs $out/bin/logstash-plugin
+      patchShebangs $out/vendor/jruby/bin
 
       wrapProgram $out/bin/logstash \
          --set JAVA_HOME "${jre}"

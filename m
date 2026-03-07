From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/39] filius: update maven deps
Date: Sat, 07 Mar 2026 01:30:08 +0000
Message-ID: <497416.patch.6a611d13aeaa@nixpkgs.nixlore.dev>
In-Reply-To: <497416@nixpkgs.nixlore.dev>
References: <497416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497416/commits/6a611d13aeaa8fe68ab4c569618b65192541c019
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filius/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
index 3bf63e93e17c..ea23e6eaf3bc 100644
--- a/pkgs/by-name/fi/filius/package.nix
+++ b/pkgs/by-name/fi/filius/package.nix
@@ -19,7 +19,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-sIcYjbWONg8Cq+dHpoBYj07cyHV7oX06Xh1zK0CHn64=";
   };
 
-  mvnHash = "sha256-/gA49V1Kjh4zJTzDCzFNwZF30ERwPk2lG6lw/jxM2Qo=";
+  mvnHash = "sha256-41NirfgR9EhHLRT3V6P5KrakYKZ6dJTlXZu6rgCAK3I=";
   mvnParameters = "-Plinux";
 
   # tests want to create an X11 window which isn't often feasible

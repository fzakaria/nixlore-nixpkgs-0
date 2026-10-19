From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/84] mmj2: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:13 +0000
Message-ID: <575970.patch.aa0237cde8b4@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/aa0237cde8b4dfeebe647f54a49f0d80535a3a27
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmj2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mm/mmj2/package.nix b/pkgs/by-name/mm/mmj2/package.nix
index 84c06933408d..a941369a2809 100644
--- a/pkgs/by-name/mm/mmj2/package.nix
+++ b/pkgs/by-name/mm/mmj2/package.nix
@@ -25,7 +25,7 @@ maven.buildMavenPackage {
     hash = "sha256-WYBrLY04+bJGzjRMs8LgHnI6lMRhQKyz15DIoLeiE2s=";
   };
 
-  mvnHash = "sha256-MTI393L/t9AXYbE9hvkIQ28WzYmjt9B22XbFSlLQQUk=";
+  mvnHash = "sha256-KAERtOusjPNitbgjFuVS0OLlUvCoS8oYrbgHZXbPM3M=";
 
   nativeBuildInputs = [ makeWrapper ];
 

From: "Jade Wilk" <j.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intellij-idea: add jadewilk maintainer
Date: Wed, 25 Nov 2026 11:03:04 +0000
Message-ID: <592989.patch.c7826a92e00a@nixpkgs.nixlore.dev>
In-Reply-To: <592989@nixpkgs.nixlore.dev>
References: <592989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592989/commits/c7826a92e00a56cd82c070914dcf9696d3630329
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intellij-idea/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix
index 1aa174138f8c..945d640c8117 100644
--- a/pkgs/by-name/in/intellij-idea/package.nix
+++ b/pkgs/by-name/in/intellij-idea/package.nix
@@ -59,6 +59,7 @@ jetbrains.mkJetBrainsProduct {
     maintainers = with lib.maintainers; [
       gytis-ivaskevicius
       tymscar
+      jadewilk
     ];
     teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;

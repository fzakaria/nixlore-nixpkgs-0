From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pulumi: remove teto from maintainers
Date: Wed, 27 May 2026 12:38:00 +0000
Message-ID: <524826.patch.f43ea11832e4@nixpkgs.nixlore.dev>
In-Reply-To: <524826@nixpkgs.nixlore.dev>
References: <524826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524826/commits/f43ea11832e427b911f4971ac0b0f246ee751432
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont use pulumi anymore
---
 pkgs/development/python-modules/pulumi/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
index 14c3cde976ab..adbed7f545ca 100644
--- a/pkgs/development/python-modules/pulumi/default.nix
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -94,7 +94,6 @@ buildPythonPackage {
     homepage = "https://www.pulumi.com";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      teto
       tie
     ];
   };

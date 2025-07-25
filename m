From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clash-verge-rev: add hhr2020 as maintainer
Date: Fri, 25 Jul 2025 02:10:58 +0000
Message-ID: <428207.patch.9bc133cb47e2@nixpkgs.nixlore.dev>
In-Reply-To: <428207@nixpkgs.nixlore.dev>
References: <428207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428207/commits/9bc133cb47e24dc8963eb4e0d452aa47e42b9c5e
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-verge-rev/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 03bd7842a401..72dd59cf546a 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -66,6 +66,7 @@ let
     maintainers = with lib.maintainers; [
       Guanran928
       bot-wxt1221
+      hhr2020
     ];
     platforms = lib.platforms.linux;
   };

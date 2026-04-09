From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: Enable feature freeze ping for gcc
Date: Thu, 09 Apr 2026 11:19:38 +0000
Message-ID: <508291.patch.b1743004a4ff@nixpkgs.nixlore.dev>
In-Reply-To: <508291@nixpkgs.nixlore.dev>
References: <508291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508291/commits/b1743004a4ff4c74df4973efe656fa545862bab9
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `gcc` is listed as [release critical package], it might make sense
to have the team included in the feature freeze ping.

[release critical package]: https://nixos.github.io/release-wiki/Release-Critical-Packages.html
---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 55ac4e52ca9e..9d228a66b7f2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -299,6 +299,7 @@ with lib.maintainers;
     ];
     scope = "Maintain GCC (GNU Compiler Collection) compilers";
     shortName = "GCC";
+    enableFeatureFreezePing = true;
   };
 
   geospatial = {

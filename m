From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] tcl: enable structuredAttrs
Date: Mon, 10 Aug 2026 12:11:44 +0000
Message-ID: <551108.patch.7b67eb7677e9@nixpkgs.nixlore.dev>
In-Reply-To: <551108@nixpkgs.nixlore.dev>
References: <551108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551108/commits/7b67eb7677e9cf77c982ecfe1d3f83c08e9cf924
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 039153d15605..2b9559662c3c 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -133,6 +133,8 @@ let
       maintainers = with lib.maintainers; [ agbrooks ];
     };
 
+    __structuredAttrs = true;
+
     passthru = rec {
       inherit release version;
       isTcl9 = lib.versions.major version == "9";

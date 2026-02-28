From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calendar-cli: depends on urllib3
Date: Sat, 28 Feb 2026 04:44:13 +0000
Message-ID: <495091.patch.ed29e3d05692@nixpkgs.nixlore.dev>
In-Reply-To: <495091@nixpkgs.nixlore.dev>
References: <495091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495091/commits/ed29e3d05692be817bac4354808bb767b7aff85f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calendar-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calendar-cli/package.nix b/pkgs/by-name/ca/calendar-cli/package.nix
index b59dda3354ee..310aa702f60c 100644
--- a/pkgs/by-name/ca/calendar-cli/package.nix
+++ b/pkgs/by-name/ca/calendar-cli/package.nix
@@ -40,6 +40,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     tzlocal
     click
     six
+    urllib3
     vobject
   ];
 

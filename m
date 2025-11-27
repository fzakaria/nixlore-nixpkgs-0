From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/43] calendar-cli: depend on vobject
Date: Thu, 27 Nov 2025 00:21:51 +0000
Message-ID: <465435.patch.e44671af6ff1@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/e44671af6ff10e8ee74d599cfdcb8e893d193db3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/tobixen/calendar-cli/issues/111
---
 pkgs/by-name/ca/calendar-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calendar-cli/package.nix b/pkgs/by-name/ca/calendar-cli/package.nix
index 88af1e0efe2b..2bfc9144085b 100644
--- a/pkgs/by-name/ca/calendar-cli/package.nix
+++ b/pkgs/by-name/ca/calendar-cli/package.nix
@@ -40,6 +40,7 @@ python3.pkgs.buildPythonApplication rec {
     tzlocal
     click
     six
+    vobject
   ];
 
   nativeCheckInputs = [

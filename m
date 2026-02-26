From: "con-f-use" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.devpi-common: add confus as maintainer
Date: Thu, 26 Feb 2026 14:18:14 +0000
Message-ID: <494383.patch.c1bc36d20f96@nixpkgs.nixlore.dev>
In-Reply-To: <494383@nixpkgs.nixlore.dev>
References: <494383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494383/commits/c1bc36d20f9672c75e7a4acb8bf0619c7fb19aad
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/devpi-common/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index 3afa306d7913..81a192e43c2e 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/devpi/devpi/blob/common-${version}/common/CHANGELOG";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      confus
       lewo
       makefu
     ];

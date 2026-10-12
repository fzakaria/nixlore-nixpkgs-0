From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.oauthenticator: add jupyter to meta.teams
Date: Mon, 12 Oct 2026 20:38:20 +0000
Message-ID: <573357.patch.bda3f4cbb1b2@nixpkgs.nixlore.dev>
In-Reply-To: <573357@nixpkgs.nixlore.dev>
References: <573357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573357/commits/bda3f4cbb1b214bee2a1c9a23ceda652f6eee4a2
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/development/python-modules/oauthenticator/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/oauthenticator/default.nix b/pkgs/development/python-modules/oauthenticator/default.nix
index 7c145e076884..aa9789ea836c 100644
--- a/pkgs/development/python-modules/oauthenticator/default.nix
+++ b/pkgs/development/python-modules/oauthenticator/default.nix
@@ -81,5 +81,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/jupyterhub/oauthenticator/blob/${version}/docs/source/reference/changelog.md";
     license = lib.licenses.bsd3;
     maintainers = [ ];
+    teams = with lib.teams; [ jupyter ];
   };
 }

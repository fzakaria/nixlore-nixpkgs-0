From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ansible-lint: add maintainer robsliwi
Date: Sat, 02 Aug 2025 15:15:09 +0000
Message-ID: <430402.patch.ddc8fb8bf3b9@nixpkgs.nixlore.dev>
In-Reply-To: <430402@nixpkgs.nixlore.dev>
References: <430402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430402/commits/ddc8fb8bf3b9d3e97a74dac2c676c22e623f1b5a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cdaf32351e459587cc079bbb3ba16e360eb70563)
---
 pkgs/by-name/an/ansible-lint/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/ansible-lint/package.nix b/pkgs/by-name/an/ansible-lint/package.nix
index b4c738b0f6e8..b5f65a8afc29 100644
--- a/pkgs/by-name/an/ansible-lint/package.nix
+++ b/pkgs/by-name/an/ansible-lint/package.nix
@@ -98,6 +98,7 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       sengaya
       HarisDotParis
+      robsliwi
     ];
   };
 }

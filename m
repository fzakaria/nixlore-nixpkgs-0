From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python312Packages.mypy-boto3-connectparticipant: 1.40.0 -> 1.40.12
Date: Wed, 20 Aug 2025 10:13:05 +0000
Message-ID: <435217.patch.bf1dae745e30@nixpkgs.nixlore.dev>
In-Reply-To: <435217@nixpkgs.nixlore.dev>
References: <435217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435217/commits/bf1dae745e30c92a6625c1a5f042dcaf8b8d953c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c73b96a2b0c8..c40abfeef0d0 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -354,8 +354,8 @@ rec {
       "sha256-dDHPNM+HVEIBXu9GFRtnnY+j5J31Z0gNfv/cd91QX4I=";
 
   mypy-boto3-connectparticipant =
-    buildMypyBoto3Package "connectparticipant" "1.40.0"
-      "sha256-+dXdtfYLf5LclRoNazidUwu9uClEFXi286bGgAVbWYU=";
+    buildMypyBoto3Package "connectparticipant" "1.40.12"
+      "sha256-b+0wJbc/LuPL7CmVy+E70eyfFepvhRN+ymAwECm/j7Q=";
 
   mypy-boto3-controltower =
     buildMypyBoto3Package "controltower" "1.40.0"

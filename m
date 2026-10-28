From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trustymail: 1.2.1 -> 1.2.2
Date: Wed, 28 Oct 2026 00:30:52 +0000
Message-ID: <579862.patch.6f3bee07d016@nixpkgs.nixlore.dev>
In-Reply-To: <579862@nixpkgs.nixlore.dev>
References: <579862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579862/commits/6f3bee07d0169ba4d4e8988514b3e18ef37158d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trustymail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trustymail/package.nix b/pkgs/by-name/tr/trustymail/package.nix
index cc623258b609..8e19ac404b5e 100644
--- a/pkgs/by-name/tr/trustymail/package.nix
+++ b/pkgs/by-name/tr/trustymail/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "trustymail";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cisagov";
     repo = "trustymail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NF89Am/sG3Ruaws2SUofrbLoEiKdYpgPuXIAKjst9hk=";
+    hash = "sha256-m3E2Uwq7peQS6laMul0NNbah/Dn69J8Ts9S8NI3sCbQ=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];

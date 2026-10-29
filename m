From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.croniter: unpin pluggy
Date: Thu, 29 Oct 2026 20:27:37 +0000
Message-ID: <580666.patch.fd9a4a7194c3@nixpkgs.nixlore.dev>
In-Reply-To: <580666@nixpkgs.nixlore.dev>
References: <580666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580666/commits/fd9a4a7194c3aece3d0a91acde5a2924330c126e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/croniter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
index f3042d87f6bf..93f01f15fe95 100644
--- a/pkgs/development/python-modules/croniter/default.nix
+++ b/pkgs/development/python-modules/croniter/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace pyproject.toml \
       --replace-fail "hatchling==1.30.1" "hatchling>=1.30.1" \
       --replace-fail "packaging==26.2" "packaging" \
+      --replace-fail "pluggy==1.6.0" "pluggy" \
       --replace-fail "trove-classifiers==2026.6.1.19" "trove-classifiers"
   '';
 

From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.affinegap: add passthru.skipBulkUpdate
Date: Wed, 06 May 2026 01:01:33 +0000
Message-ID: <517093.patch.75b977b49c1b@nixpkgs.nixlore.dev>
In-Reply-To: <517093@nixpkgs.nixlore.dev>
References: <517093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517093/commits/75b977b49c1ba4a347414fa9d0fd07e8b87bc7f3
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/affinegap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/affinegap/default.nix b/pkgs/development/python-modules/affinegap/default.nix
index 6d315b347729..994e32f831c2 100644
--- a/pkgs/development/python-modules/affinegap/default.nix
+++ b/pkgs/development/python-modules/affinegap/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage rec {
     "affinegap"
   ];
 
+  passthru.skipBulkUpdate = true;
+
   meta = {
     description = "Cython implementation of the affine gap string distance";
     homepage = "https://github.com/dedupeio/affinegap";

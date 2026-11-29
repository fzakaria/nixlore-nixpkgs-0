From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obfs4: enable structuredAttrs
Date: Sun, 29 Nov 2026 23:09:03 +0000
Message-ID: <595276.patch.d0c8750ccd84@nixpkgs.nixlore.dev>
In-Reply-To: <595276@nixpkgs.nixlore.dev>
References: <595276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595276/commits/d0c8750ccd84a0e3eadc3d8dbf4cd2f6d2cf5687
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obfs4/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ob/obfs4/package.nix b/pkgs/by-name/ob/obfs4/package.nix
index 4e3d42d77703..f94ffc544536 100644
--- a/pkgs/by-name/ob/obfs4/package.nix
+++ b/pkgs/by-name/ob/obfs4/package.nix
@@ -11,6 +11,8 @@ buildGoModule (finalAttrs: {
   pname = "obfs4";
   version = "0.10.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
     group = "tpo";

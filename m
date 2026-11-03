From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerc: enable structuredAttrs
Date: Tue, 03 Nov 2026 23:44:55 +0000
Message-ID: <582892.patch.04e5485604e7@nixpkgs.nixlore.dev>
In-Reply-To: <582892@nixpkgs.nixlore.dev>
References: <582892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582892/commits/04e5485604e7619bf89109e36558abea72961063
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
index 0da9ab40926a..f49bc07e6dac 100644
--- a/pkgs/by-name/ae/aerc/package.nix
+++ b/pkgs/by-name/ae/aerc/package.nix
@@ -19,6 +19,8 @@ buildGoModule (finalAttrs: {
   pname = "aerc";
   version = "0.22.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromSourcehut {
     owner = "~rjarry";
     repo = "aerc";

From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbigkit: enable strictDeps, __structuredAttrs
Date: Mon, 30 Nov 2026 18:58:25 +0000
Message-ID: <595721.patch.6fceec5f62fe@nixpkgs.nixlore.dev>
In-Reply-To: <595721@nixpkgs.nixlore.dev>
References: <595721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595721/commits/6fceec5f62feef29d29dd76a64339ab2f63cb70f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/jb/jbigkit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
index 46b66f21f6b2..d93745bb9341 100644
--- a/pkgs/by-name/jb/jbigkit/package.nix
+++ b/pkgs/by-name/jb/jbigkit/package.nix
@@ -90,6 +90,9 @@ stdenv.mkDerivation (finalAttrs: {
   # Testing deletes all files on each test, causes test failures.
   enableParallelChecking = false;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Software implementation of the JBIG1 data compression standard";
     homepage = "http://www.cl.cam.ac.uk/~mgk25/jbigkit/";

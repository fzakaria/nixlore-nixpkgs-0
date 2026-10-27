From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotosocial: enable structuredAttrs
Date: Tue, 27 Oct 2026 00:53:57 +0000
Message-ID: <579471.patch.84f164bfca0b@nixpkgs.nixlore.dev>
In-Reply-To: <579471@nixpkgs.nixlore.dev>
References: <579471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579471/commits/84f164bfca0bd696abcdfdfe51005469edd3e08e
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotosocial/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index c65ac3fa4767..7d0f46a315f1 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -25,6 +25,8 @@ buildGoModule (finalAttrs: {
   pname = "gotosocial";
   version = "0.22.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromCodeberg {
     owner = "superseriousbusiness";
     repo = "gotosocial";

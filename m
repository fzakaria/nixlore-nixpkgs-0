From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anko: enable structuredAttrs
Date: Mon, 02 Nov 2026 15:52:36 +0000
Message-ID: <582289.patch.b706fc914363@nixpkgs.nixlore.dev>
In-Reply-To: <582289@nixpkgs.nixlore.dev>
References: <582289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582289/commits/b706fc914363e51eb48672ca893f23dbb0092b32
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anko/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/anko/package.nix b/pkgs/by-name/an/anko/package.nix
index d2d6eaaee955..95169bed9ff7 100644
--- a/pkgs/by-name/an/anko/package.nix
+++ b/pkgs/by-name/an/anko/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "anko";
   version = "0.1.9";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mattn";
     repo = "anko";

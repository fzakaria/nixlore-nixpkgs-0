From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godns: enable structuredAttrs
Date: Wed, 04 Nov 2026 14:03:40 +0000
Message-ID: <583194.patch.1726170fc54c@nixpkgs.nixlore.dev>
In-Reply-To: <583194@nixpkgs.nixlore.dev>
References: <583194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583194/commits/1726170fc54cce8c5ea1d76d4ef3465a74ea1a31
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godns/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/godns/package.nix b/pkgs/by-name/go/godns/package.nix
index 6e18ac4a8911..5c6773dab829 100644
--- a/pkgs/by-name/go/godns/package.nix
+++ b/pkgs/by-name/go/godns/package.nix
@@ -12,6 +12,8 @@ buildGoModule (finalAttrs: {
   pname = "godns";
   version = "3.3.6";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "TimothyYe";
     repo = "godns";

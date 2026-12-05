From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yodl: enable strictDeps, structuredAttrs
Date: Sat, 05 Dec 2026 19:43:15 +0000
Message-ID: <598076.patch.127cd49b2fca@nixpkgs.nixlore.dev>
In-Reply-To: <598076@nixpkgs.nixlore.dev>
References: <598076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598076/commits/127cd49b2fca979b96ae860b84d9eaa284be03d8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yodl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/yo/yodl/package.nix b/pkgs/by-name/yo/yodl/package.nix
index 7e284a61bedc..2fa4f5e1d8fa 100644
--- a/pkgs/by-name/yo/yodl/package.nix
+++ b/pkgs/by-name/yo/yodl/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QnEjMHuZHj+iPlmiPsAcaNF8RRd/Ld59PA1neuzo1Go=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   setSourceRoot = ''
     sourceRoot=$(echo */yodl)
   '';

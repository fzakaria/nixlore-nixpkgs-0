From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol: relax requests
Date: Wed, 20 May 2026 22:06:14 +0000
Message-ID: <522399.patch.f305896212c0@nixpkgs.nixlore.dev>
In-Reply-To: <522399@nixpkgs.nixlore.dev>
References: <522399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522399/commits/f305896212c00a825b498a8196e8fb1abb8aa69c
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index fa6a966b59be..a58b67efd9b2 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -24,6 +24,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "requests"
     "rich"
     "supabase"
+    "cryptography"
   ];
 
   dependencies =

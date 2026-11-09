From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thonny: fix build
Date: Mon, 09 Nov 2026 10:30:46 +0000
Message-ID: <585369.patch.e0aaaafb9d33@nixpkgs.nixlore.dev>
In-Reply-To: <585369@nixpkgs.nixlore.dev>
References: <585369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585369/commits/e0aaaafb9d3322c4d5f470176752c2e53c572156
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thonny/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/thonny/package.nix b/pkgs/by-name/th/thonny/package.nix
index 80b27407bbc5..7939ce8231e8 100644
--- a/pkgs/by-name/th/thonny/package.nix
+++ b/pkgs/by-name/th/thonny/package.nix
@@ -64,7 +64,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail '<0.12.0' '<0.13.0'
+      --replace-fail '>=0.11.6,<0.12.0' '>=0.13'
   '';
 
   preFixup = ''

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-12-04 -> 2026-12-06
Date: Tue, 08 Dec 2026 08:23:15 +0000
Message-ID: <599116.patch.8576d6e33924@nixpkgs.nixlore.dev>
In-Reply-To: <599116@nixpkgs.nixlore.dev>
References: <599116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599116/commits/8576d6e339242dd6dc1382001cbebae403b943aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-12-04...2026-12-06
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 27bc01860c37..4d1893348636 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-12-04";
+  version = "2026-12-06";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-gN0Am+8pnKq+/Nppcbwn1i1zehlY+U0539D3dasQCQU=";
+    hash = "sha256-17jQyZ+mZDlQ5LqVtmtpgou4Z6AuGx5LMsjPE0zFVHU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

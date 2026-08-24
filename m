From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] mailcap: enable strictDeps
Date: Mon, 24 Aug 2026 09:35:12 +0000
Message-ID: <556004.patch.6bfd89fe5f8a@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/6bfd89fe5f8a369b4e093badf6eaaedb97c7d106
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailcap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mailcap/package.nix b/pkgs/by-name/ma/mailcap/package.nix
index aa234c7471c8..94437fb41acc 100644
--- a/pkgs/by-name/ma/mailcap/package.nix
+++ b/pkgs/by-name/ma/mailcap/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mkAyIC/A0rCFj0GxZzianP5SrCTsKC5kebkHZTGd4RM=";
   };
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 

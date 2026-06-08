From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etlegacy-unwrapped,etlegacy: fix `mainProgram` typo
Date: Mon, 08 Jun 2026 06:37:39 +0000
Message-ID: <529405.patch.783c5229a1a4@nixpkgs.nixlore.dev>
In-Reply-To: <529405@nixpkgs.nixlore.dev>
References: <529405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529405/commits/783c5229a1a4ec57f3f6cb75293d05f6554653f3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy-unwrapped/package.nix | 2 +-
 pkgs/by-name/et/etlegacy/package.nix           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index eacd38703062..73b9e82e8e6e 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -34,7 +34,7 @@ let
     else if stdenv.hostPlatform.isAarch64 then
       "aarch64"
     else if stdenv.hostPlatform.isi686 then
-      "386"
+      "i386"
     else
       throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
 in
diff --git a/pkgs/by-name/et/etlegacy/package.nix b/pkgs/by-name/et/etlegacy/package.nix
index b420c87e66a7..28d3f0aff364 100644
--- a/pkgs/by-name/et/etlegacy/package.nix
+++ b/pkgs/by-name/et/etlegacy/package.nix
@@ -14,7 +14,7 @@ let
     else if stdenv.hostPlatform.isAarch64 then
       "aarch64"
     else if stdenv.hostPlatform.isi686 then
-      "386"
+      "i386"
     else
       throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
 in

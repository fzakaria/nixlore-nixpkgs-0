From: "Sid Bayeck" <sidbayeck@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] speedynote: add `strictDeps = true;` for nixpkgs-vet
Date: Mon, 28 Sep 2026 14:54:03 +0000
Message-ID: <567899.patch.a6b27fba1160@nixpkgs.nixlore.dev>
In-Reply-To: <567899@nixpkgs.nixlore.dev>
References: <567899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567899/commits/a6b27fba1160338211bafc084b70ad958d48fbfd
X-GitHub-Login: XaydBayeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speedynote/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/speedynote/package.nix b/pkgs/by-name/sp/speedynote/package.nix
index d6ba51a4ed2b..705b097a92e9 100644
--- a/pkgs/by-name/sp/speedynote/package.nix
+++ b/pkgs/by-name/sp/speedynote/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
   pname = "speedynote";
   version = "1.6.3";
 
+  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {

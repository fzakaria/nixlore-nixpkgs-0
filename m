From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memento: 2.0.2 -> 2.1.0
Date: Sat, 21 Nov 2026 18:49:06 +0000
Message-ID: <591413.patch.dfb36be5da59@nixpkgs.nixlore.dev>
In-Reply-To: <591413@nixpkgs.nixlore.dev>
References: <591413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591413/commits/dfb36be5da597de0d7eed1322fbc99e09a6c73ca
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memento/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memento/package.nix b/pkgs/by-name/me/memento/package.nix
index 365e4e6836c3..0a46af1af402 100644
--- a/pkgs/by-name/me/memento/package.nix
+++ b/pkgs/by-name/me/memento/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "memento";
-  version = "2.0.2";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "ripose-jp";
     repo = "Memento";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PVGzPd9t8FNZ3kLLueDIzIKAgagW7avDMFp6NKtSCD0=";
+    hash = "sha256-+KTBPqgqSO/fstuGxTRxEwSuFbtHgkxJ55ktL9nutKg=";
   };
 
   postPatch = ''

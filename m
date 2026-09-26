From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/51] paperclip: pin documented trusted-local validation source
Date: Sat, 26 Sep 2026 21:00:41 +0000
Message-ID: <567242.patch.6e82ea4ba040@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/6e82ea4ba040a13964058c9d9714a54a1ad09936
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Advance the immutable draft fork pin to the signed documentation revision recording the passing split-node VM and the remaining full-suite and recovery gates. Only the deployment contract document changed; the pinned Rust and pnpm lockfiles are unchanged.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 5753947413ee..67892a7113c6 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "fa63bab7b4b9eff0181c0b4a1f6712f4d0d53bde";
-    hash = "sha256-49eRwab9M0G3pRYISW/wlTPBQCGWHIcPpmE0YKQocTA=";
+    rev = "96bf11d46055d7b9b0e1c0d624797b1056c3161c";
+    hash = "sha256-Nb8B7aGBkEOBzqiSkUO1ukLWVrpbW1h9STNGHj4nbko=";
   };
   runtimePath = lib.makeBinPath [
     curl

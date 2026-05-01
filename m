From: "Kaeeraa" <kaeeraa@nebula-nook.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ayugram-desktop: 6.3.10->6.7.8
Date: Fri, 01 May 2026 16:32:01 +0000
Message-ID: <515532.patch.b06d3b413f05@nixpkgs.nixlore.dev>
In-Reply-To: <515532@nixpkgs.nixlore.dev>
References: <515532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515532/commits/b06d3b413f050a1aa8259316d1681e52b60e40d4
X-GitHub-Login: fractal-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index 38a5f7b4f486..c76d19107fc4 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -12,7 +12,7 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "ayugram-desktop-unwrapped";
-      version = "6.3.10";
+      version = "6.7.8";
 
       src = fetchFromGitHub {
         owner = "AyuGram";

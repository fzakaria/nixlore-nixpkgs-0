From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: don't greet emacs
Date: Tue, 17 Mar 2026 14:53:39 +0000
Message-ID: <500743.patch.37a7f5f534e2@nixpkgs.nixlore.dev>
In-Reply-To: <500743@nixpkgs.nixlore.dev>
References: <500743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500743/commits/37a7f5f534e26c1fc58eafa44e4f08d5aad9f3da
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello back from emacs; nix-mode can parse this just fine these days!
---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index c0aaf6369ae1..a4997eb3d576 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -204,7 +204,7 @@ stdenv.mkDerivation {
       ln -s "$out/bin/chromium" "$out/bin/chromium-browser"
 
       mkdir -p "$out/share"
-      for f in '${chromium.browser}'/share/*; do # hello emacs */
+      for f in '${chromium.browser}'/share/*; do
         ln -s -t "$out/share/" "$f"
       done
     '';

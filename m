From: "Tommimon" <37435103+Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottom: Fix application icon
Date: Sat, 15 Nov 2025 15:08:54 +0000
Message-ID: <461945.patch.8a9cbc26fecc@nixpkgs.nixlore.dev>
In-Reply-To: <461945@nixpkgs.nixlore.dev>
References: <461945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461945/commits/8a9cbc26feccbc6554466a70d314000897c69907
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
index 9afdac3ebfdf..2d405198427e 100644
--- a/pkgs/by-name/bo/bottom/package.nix
+++ b/pkgs/by-name/bo/bottom/package.nix
@@ -33,6 +33,7 @@ rustPlatform.buildRustPackage rec {
       --zsh target/tmp/bottom/completion/_btm
 
     install -Dm444 desktop/bottom.desktop -t $out/share/applications
+    install -Dm644 assets/icons/bottom.svg -t $out/share/icons/hicolor/scalable/apps
   '';
 
   preCheck = ''

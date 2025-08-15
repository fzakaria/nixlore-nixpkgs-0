From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] alot: add changelog to meta
Date: Fri, 15 Aug 2025 07:32:59 +0000
Message-ID: <433918.patch.8451f41c4a31@nixpkgs.nixlore.dev>
In-Reply-To: <433918@nixpkgs.nixlore.dev>
References: <433918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433918/commits/8451f41c4a31df6ee73b5c34cab0eecfce608b71
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alot/package.nix b/pkgs/by-name/al/alot/package.nix
index aa7fb4dcd1b2..86e687adc23d 100644
--- a/pkgs/by-name/al/alot/package.nix
+++ b/pkgs/by-name/al/alot/package.nix
@@ -96,6 +96,7 @@ buildPythonApplication rec {
   meta = with lib; {
     homepage = "https://github.com/pazz/alot";
     description = "Terminal MUA using notmuch mail";
+    changelog = "https://github.com/pazz/alot/releases/tag/${src.tag}";
     mainProgram = "alot";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;

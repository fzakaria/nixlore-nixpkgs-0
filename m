From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insomnia: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 21:11:10 +0000
Message-ID: <495966.patch.157e88467bf1@nixpkgs.nixlore.dev>
In-Reply-To: <495966@nixpkgs.nixlore.dev>
References: <495966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495966/commits/157e88467bf15c8d1ff9a02f7e0ece78b7685a7f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insomnia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/insomnia/package.nix b/pkgs/by-name/in/insomnia/package.nix
index 3b2eea97dcf5..ae533545be65 100644
--- a/pkgs/by-name/in/insomnia/package.nix
+++ b/pkgs/by-name/in/insomnia/package.nix
@@ -82,7 +82,7 @@ else
       ''
         # Install XDG Desktop file and its icon
         install -Dm444 ${appimageContents}/insomnia.desktop -t $out/share/applications
-        install -Dm444 ${appimageContents}/insomnia.png -t $out/share/pixmaps
+        install -Dm444 ${appimageContents}/insomnia.png -t $out/share/icons/
         # Replace wrong exec statement in XDG Desktop file
         substituteInPlace $out/share/applications/insomnia.desktop \
             --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=insomnia'

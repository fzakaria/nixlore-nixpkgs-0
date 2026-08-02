From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] calls: add gnome team
Date: Sun, 02 Aug 2026 13:17:51 +0000
Message-ID: <548412.patch.7702c44339b1@nixpkgs.nixlore.dev>
In-Reply-To: <548412@nixpkgs.nixlore.dev>
References: <548412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548412/commits/7702c44339b1154103e1a72e5d08c367d927cf18
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calls/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calls/package.nix b/pkgs/by-name/ca/calls/package.nix
index e5bbe584a4c1..8050230eb33f 100644
--- a/pkgs/by-name/ca/calls/package.nix
+++ b/pkgs/by-name/ca/calls/package.nix
@@ -137,6 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.gnome.org/GNOME/calls/-/blob/v${finalAttrs.version}/NEWS";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ craigem ];
+    teams = [ lib.teams.gnome ];
     platforms = lib.platforms.linux;
     mainProgram = "gnome-calls";
   };

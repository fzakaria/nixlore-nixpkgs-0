From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] calls: add gnome team
Date: Thu, 06 Aug 2026 13:31:13 +0000
Message-ID: <549878.patch.ee21386a81d2@nixpkgs.nixlore.dev>
In-Reply-To: <549878@nixpkgs.nixlore.dev>
References: <549878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549878/commits/ee21386a81d2a9d48ac4e795e7858efcadf227b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7702c44339b1154103e1a72e5d08c367d927cf18)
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

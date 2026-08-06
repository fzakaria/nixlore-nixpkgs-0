From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] calls: add changelog
Date: Thu, 06 Aug 2026 13:31:09 +0000
Message-ID: <549878.patch.18eb57d3e5a1@nixpkgs.nixlore.dev>
In-Reply-To: <549878@nixpkgs.nixlore.dev>
References: <549878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549878/commits/18eb57d3e5a1e807cddc7e58a209da312261a957
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 387c6d87b51cdbaedd8f165c0d978921173c77b9)
---
 pkgs/by-name/ca/calls/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calls/package.nix b/pkgs/by-name/ca/calls/package.nix
index 85350e4e8569..5b2ba6c060d9 100644
--- a/pkgs/by-name/ca/calls/package.nix
+++ b/pkgs/by-name/ca/calls/package.nix
@@ -127,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Phone dialer and call handler";
     longDescription = "GNOME Calls is a phone dialer and call handler. Setting NixOS option `programs.calls.enable = true` is recommended.";
     homepage = "https://gitlab.gnome.org/GNOME/calls";
+    changelog = "https://gitlab.gnome.org/GNOME/calls/-/blob/v${finalAttrs.version}/NEWS";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ craigem ];
     platforms = lib.platforms.linux;

From: "Elias Khanzada" <enzuru@thundermail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-mahjongg: enable tests
Date: Fri, 18 Sep 2026 02:41:25 +0000
Message-ID: <564416.patch.906ded2f2e8c@nixpkgs.nixlore.dev>
In-Reply-To: <564416@nixpkgs.nixlore.dev>
References: <564416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564416/commits/906ded2f2e8c20b101da1d8651ff1ca062f0e88a
X-GitHub-Login: enzuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Opus 5, claude-opus-5)
---
 pkgs/by-name/gn/gnome-mahjongg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-mahjongg/package.nix b/pkgs/by-name/gn/gnome-mahjongg/package.nix
index 1545277bb26e..15b3f296cd57 100644
--- a/pkgs/by-name/gn/gnome-mahjongg/package.nix
+++ b/pkgs/by-name/gn/gnome-mahjongg/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
   ];
 
+  doCheck = true;
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gnome-mahjongg";

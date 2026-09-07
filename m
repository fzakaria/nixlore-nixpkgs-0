From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpu-screen-recorder-gtk: modernize
Date: Mon, 07 Sep 2026 23:13:14 +0000
Message-ID: <561080.patch.df5b8ab1369b@nixpkgs.nixlore.dev>
In-Reply-To: <561080@nixpkgs.nixlore.dev>
References: <561080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561080/commits/df5b8ab1369b2bf66e5eabd2fc993c6ff39f243d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
index 6a9a762fb633..cd8fa4d5c2bd 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
@@ -51,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   preFixup =
     let
       gpu-screen-recorder-wrapped = gpu-screen-recorder.override {

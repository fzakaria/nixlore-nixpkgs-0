From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] lsp-plugins: mention vst3 support in longDescription
Date: Wed, 05 Nov 2025 21:34:00 +0000
Message-ID: <458949.patch.f4b132921d9b@nixpkgs.nixlore.dev>
In-Reply-To: <458949@nixpkgs.nixlore.dev>
References: <458949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458949/commits/f4b132921d9be12845bb2bdb155aa36c579432e1
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsp-plugins/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ls/lsp-plugins/package.nix b/pkgs/by-name/ls/lsp-plugins/package.nix
index 006ca5f0e8e5..071c3b9b0534 100644
--- a/pkgs/by-name/ls/lsp-plugins/package.nix
+++ b/pkgs/by-name/ls/lsp-plugins/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
       - LADSPA - set of plugins for Linux Audio Developer's Simple Plugin API
       - LV2 - set of plugins and UIs for Linux Audio Developer's Simple Plugin API (LADSPA) version 2
       - LinuxVST - set of plugins and UIs for Steinberg's VST 2.4 format ported on GNU/Linux Platform
+      - VST3 - set of plugins and UIs for Steinberg's VST 3 format
       - JACK - Standalone versions for JACK Audio connection Kit with UI
 
       Contains the following plugins (https://lsp-plug.in/?page=plugins)

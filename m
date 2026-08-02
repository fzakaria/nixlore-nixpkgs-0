From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] freifunk-meshviewer: Enable strictDeps and __structuredAttrs
Date: Sun, 02 Aug 2026 03:07:04 +0000
Message-ID: <548300.patch.e32b157801a7@nixpkgs.nixlore.dev>
In-Reply-To: <548300@nixpkgs.nixlore.dev>
References: <548300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548300/commits/e32b157801a79e6b6c6a2b13db82b08c0cd1512d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fr/freifunk-meshviewer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/freifunk-meshviewer/package.nix b/pkgs/by-name/fr/freifunk-meshviewer/package.nix
index 2113ba0fc0b5..30aa0fb80645 100644
--- a/pkgs/by-name/fr/freifunk-meshviewer/package.nix
+++ b/pkgs/by-name/fr/freifunk-meshviewer/package.nix
@@ -9,6 +9,9 @@ buildNpmPackage (finalAttrs: {
 
   version = "13.1.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "freifunk";
     repo = "meshviewer";

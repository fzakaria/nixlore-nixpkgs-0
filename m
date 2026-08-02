From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] em100: Enable strictDeps and __structuredAttrs
Date: Sun, 02 Aug 2026 03:07:03 +0000
Message-ID: <548300.patch.ece07a3c2506@nixpkgs.nixlore.dev>
In-Reply-To: <548300@nixpkgs.nixlore.dev>
References: <548300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548300/commits/ece07a3c250632d549a978ace473a6fac4cd487e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/em/em100/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/em/em100/package.nix b/pkgs/by-name/em/em100/package.nix
index f1946be5e606..c075386081fc 100644
--- a/pkgs/by-name/em/em100/package.nix
+++ b/pkgs/by-name/em/em100/package.nix
@@ -11,6 +11,9 @@ stdenv.mkDerivation {
   pname = "em100";
   version = "0-unstable-2024-11-14";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchgit {
     url = "https://review.coreboot.org/em100";
     # No git tags available. Use latest rev from the main branch.

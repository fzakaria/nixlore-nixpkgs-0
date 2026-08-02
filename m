From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] libjaylink: Enable strictDeps and __structuredAttrs
Date: Sun, 02 Aug 2026 03:07:05 +0000
Message-ID: <548300.patch.061d8ce1dc7a@nixpkgs.nixlore.dev>
In-Reply-To: <548300@nixpkgs.nixlore.dev>
References: <548300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548300/commits/061d8ce1dc7a2c979fa53aa79eeac4378c18679f
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libjaylink/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
index 4744f1871627..5bd0155ce861 100644
--- a/pkgs/by-name/li/libjaylink/package.nix
+++ b/pkgs/by-name/li/libjaylink/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libjaylink";
   version = "0.4.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.zapb.de";
     owner = "libjaylink";

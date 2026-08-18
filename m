From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnucobol: enable __structuredAttrs
Date: Tue, 18 Aug 2026 15:54:24 +0000
Message-ID: <553979.patch.7d32cab9b4e9@nixpkgs.nixlore.dev>
In-Reply-To: <553979@nixpkgs.nixlore.dev>
References: <553979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553979/commits/7d32cab9b4e9ece9070e901c3cae97681330a718
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucobol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
index 70931643a432..2e422c7e571b 100644
--- a/pkgs/by-name/gn/gnucobol/package.nix
+++ b/pkgs/by-name/gn/gnucobol/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gnucobol";
   version = "3.2";
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {

From: "Clara Rostock" <clara@complexvector.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] svt-av1-hdr: add ccicnce113424 as maintainer
Date: Thu, 18 Jun 2026 23:25:00 +0000
Message-ID: <533141.patch.a6eb38554d79@nixpkgs.nixlore.dev>
In-Reply-To: <533141@nixpkgs.nixlore.dev>
References: <533141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533141/commits/a6eb38554d7952c2d2dbf7f6442f09494817ed6a
X-GitHub-Login: claraphyll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-hdr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sv/svt-av1-hdr/package.nix b/pkgs/by-name/sv/svt-av1-hdr/package.nix
index a644b96da539..52542ea93341 100644
--- a/pkgs/by-name/sv/svt-av1-hdr/package.nix
+++ b/pkgs/by-name/sv/svt-av1-hdr/package.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
+      ccicnce113424
       claraphyll
     ];
     mainProgram = "SvtAv1EncApp";

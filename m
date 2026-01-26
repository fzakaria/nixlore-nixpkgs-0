From: "jrrom" <77691121+jrrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncgopher: add jrrom as maintainer
Date: Mon, 26 Jan 2026 15:33:55 +0000
Message-ID: <484053.patch.f6923ca3a451@nixpkgs.nixlore.dev>
In-Reply-To: <484053@nixpkgs.nixlore.dev>
References: <484053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484053/commits/f6923ca3a451a451553e106e31f0443d46afbca5
X-GitHub-Login: jrrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncgopher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nc/ncgopher/package.nix b/pkgs/by-name/nc/ncgopher/package.nix
index 841625e75073..93cdefb3abf9 100644
--- a/pkgs/by-name/nc/ncgopher/package.nix
+++ b/pkgs/by-name/nc/ncgopher/package.nix
@@ -37,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Gopher and gemini client for the modern internet";
     homepage = "https://github.com/jansc/ncgopher";
     license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ jrrom ];
     platforms = lib.platforms.linux;
     mainProgram = "ncgopher";
   };

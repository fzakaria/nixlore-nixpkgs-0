From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: adds myself to n8n maintainers
Date: Tue, 03 Mar 2026 10:47:42 +0000
Message-ID: <496172.patch.abbec8f4be4f@nixpkgs.nixlore.dev>
In-Reply-To: <496172@nixpkgs.nixlore.dev>
References: <496172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496172/commits/abbec8f4be4fa942872ecf6363c9c0621ff2c11f
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index cd5de0265588..0d32e1eaa21f 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -135,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
       gepbird
       AdrienLemaire
       sweenu
+      wrbbz
     ];
     license = lib.licenses.sustainableUse;
     mainProgram = "n8n";

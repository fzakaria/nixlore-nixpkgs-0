From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] localtunnel: move updateScript to passthru
Date: Mon, 04 May 2026 14:38:10 +0000
Message-ID: <516531.patch.36b8c67c84ab@nixpkgs.nixlore.dev>
In-Reply-To: <516531@nixpkgs.nixlore.dev>
References: <516531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516531/commits/36b8c67c84ab7d99633fc42e8da2ee7b4104b5bf
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localtunnel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/localtunnel/package.nix b/pkgs/by-name/lo/localtunnel/package.nix
index 6005a6ca1f5d..cf15b0574417 100644
--- a/pkgs/by-name/lo/localtunnel/package.nix
+++ b/pkgs/by-name/lo/localtunnel/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
   ];
 
-  updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     changelog = "https://github.com/localtunnel/localtunnel/blob/v${finalAttrs.version}/CHANGELOG.md";

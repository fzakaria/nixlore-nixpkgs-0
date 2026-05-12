From: "Rajveer Singh" <168363474+SINGH-RAJVEER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs/nixbox: enable __structuredAttrs and format package.nix
Date: Tue, 12 May 2026 10:15:28 +0000
Message-ID: <519327.patch.f3ce135dad2b@nixpkgs.nixlore.dev>
In-Reply-To: <519327@nixpkgs.nixlore.dev>
References: <519327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519327/commits/f3ce135dad2bc5fa465b7483b90cbc17c4f0df0d
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixbox/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixbox/package.nix b/pkgs/by-name/ni/nixbox/package.nix
index ad73cb60064e..44eaef10d84f 100644
--- a/pkgs/by-name/ni/nixbox/package.nix
+++ b/pkgs/by-name/ni/nixbox/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-3YJ56WxmTSNSSe8KhX0SLhMt1MXyDa1XAgUsyHHbLtI=";
 
+  __structuredAttrs = true;
+
   meta = with lib; {
     description = "TUI package manager for NixOS that wires selections into your flake + home-manager config";
     homepage = "https://github.com/SINGH-RAJVEER/nix-box";

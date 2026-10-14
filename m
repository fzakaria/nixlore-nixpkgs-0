From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper: fix IME support on linux
Date: Wed, 14 Oct 2026 00:22:20 +0000
Message-ID: <573831.patch.1699d20fc68b@nixpkgs.nixlore.dev>
In-Reply-To: <573831@nixpkgs.nixlore.dev>
References: <573831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573831/commits/1699d20fc68bacf6c6b2537a4686d170f5f6fc5a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reaper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/reaper/package.nix b/pkgs/by-name/re/reaper/package.nix
index 1f4ecf15feec..00e19513f81c 100644
--- a/pkgs/by-name/re/reaper/package.nix
+++ b/pkgs/by-name/re/reaper/package.nix
@@ -125,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
               xdotool
               stdenv.cc.cc
               openssl
+              gtk3 # For IME support
             ]
           }"
 

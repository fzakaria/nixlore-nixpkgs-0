From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] iproute2: add `man` output
Date: Wed, 10 Jun 2026 23:08:38 +0000
Message-ID: <530539.patch.d3988cb7a81a@nixpkgs.nixlore.dev>
In-Reply-To: <530539@nixpkgs.nixlore.dev>
References: <530539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530539/commits/d3988cb7a81aa4dd16169f0d7db4c99513033c48
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

out: 5112K -> 4460K
man: 0K -> 652K
---
 pkgs/by-name/ip/iproute2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index 2ad8fa7c8a26..e43cf30bec6b 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
     "out"
     "dev"
     "scripts"
+    "man"
   ];
 
   configureFlags = [

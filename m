From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] quick-webapps: remove unused dependencies
Date: Sat, 01 Nov 2025 15:14:56 +0000
Message-ID: <457561.patch.d48314b76212@nixpkgs.nixlore.dev>
In-Reply-To: <457561@nixpkgs.nixlore.dev>
References: <457561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457561/commits/d48314b76212d547d18bcbb1b79d1a6e62a3b0b3
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quick-webapps/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
index 6ca5c300d1c5..6f62c5f7a1e3 100644
--- a/pkgs/by-name/qu/quick-webapps/package.nix
+++ b/pkgs/by-name/qu/quick-webapps/package.nix
@@ -6,12 +6,10 @@
 
   just,
   pkg-config,
-  makeBinaryWrapper,
   libcosmicAppHook,
 
   libxkbcommon,
   openssl,
-  wayland,
 
   nix-update-script,
 }:

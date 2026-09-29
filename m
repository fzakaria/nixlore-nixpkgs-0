From: "Zorgosto" <zorgosto@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nym-vpn: set vergen default env vars
Date: Tue, 29 Sep 2026 20:02:58 +0000
Message-ID: <568366.patch.e182f87a9ad9@nixpkgs.nixlore.dev>
In-Reply-To: <568366@nixpkgs.nixlore.dev>
References: <568366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568366/commits/e182f87a9ad9bb10aca223d47f980379b18e2022
X-GitHub-Login: Zorgosto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ny/nym-vpn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ny/nym-vpn/package.nix b/pkgs/by-name/ny/nym-vpn/package.nix
index b2e1b74a51bd..20fc8f0b4dbd 100644
--- a/pkgs/by-name/ny/nym-vpn/package.nix
+++ b/pkgs/by-name/ny/nym-vpn/package.nix
@@ -132,6 +132,8 @@ let
       "nym-diagnostic"
     ];
 
+    env.VERGEN_DEFAULT_ON_ERROR = "1";
+
     postPatch = ''
       shopt -s nullglob
 

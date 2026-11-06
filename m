From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: add ethancedwards8 as darwin maintainer
Date: Fri, 06 Nov 2026 15:26:16 +0000
Message-ID: <584050.patch.2d4a703eea73@nixpkgs.nixlore.dev>
In-Reply-To: <584050@nixpkgs.nixlore.dev>
References: <584050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584050/commits/2d4a703eea736a55b0c0d70b63bfa660ee7a98da
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ri/rio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index e657b3338116..6e73190b3e71 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -159,6 +159,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       tornax
       otavio
       oluceps
+      ethancedwards8 # darwin
     ];
     platforms = lib.platforms.unix;
     changelog = "https://github.com/raphamorim/rio/releases/tag/v${finalAttrs.version}";

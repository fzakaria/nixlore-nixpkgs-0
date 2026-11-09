From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: correct trusted-public-keys documentation
Date: Mon, 09 Nov 2026 18:09:04 +0000
Message-ID: <585614.patch.2241e5de50c5@nixpkgs.nixlore.dev>
In-Reply-To: <585614@nixpkgs.nixlore.dev>
References: <585614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585614/commits/2241e5de50c54b897394147e2a47499643a99860
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index f62705add8a0..17d9ddddd5cd 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -343,7 +343,7 @@ in
               example = [ "hydra.nixos.org-1:CNHJZBh9K4tP3EKF6FkkgeVYsS3ohTl+oS0Qa8bezVs=" ];
               description = ''
                 List of public keys used to sign binary caches. If
-                {option}`nix.settings.trusted-public-keys` is enabled,
+                {option}`nix.settings.require-sigs` is enabled,
                 then Nix will use a binary from a binary cache if and only
                 if it is signed by *any* of the keys
                 listed here. By default, only the key for

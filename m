From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/programs/fish: remove unnecessary `[]`
Date: Sat, 22 Nov 2025 18:31:36 +0000
Message-ID: <464063.patch.f14f194f4372@nixpkgs.nixlore.dev>
In-Reply-To: <464063@nixpkgs.nixlore.dev>
References: <464063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464063/commits/f14f194f4372ca52b3533419ad124021aa37e0d6
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 4e89b270970d..98915f530e82 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -302,8 +302,7 @@ in
       # include programs that bring their own completions
       {
         pathsToLink =
-          [ ]
-          ++ lib.optional cfg.vendor.config.enable "/share/fish/vendor_conf.d"
+          lib.optional cfg.vendor.config.enable "/share/fish/vendor_conf.d"
           ++ lib.optional cfg.vendor.completions.enable "/share/fish/vendor_completions.d"
           ++ lib.optional cfg.vendor.functions.enable "/share/fish/vendor_functions.d";
       }

From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] nixosTests.firezone: use default_type option for content type
Date: Tue, 16 Dec 2025 21:41:49 +0000
Message-ID: <471466.patch.7ea0b2bbd6d3@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/7ea0b2bbd6d3c47a78a1e48e3d28bb334b50675a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/firezone/firezone.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/firezone/firezone.nix b/nixos/tests/firezone/firezone.nix
index 9f87fdd99336..c7f78e3cbad5 100644
--- a/nixos/tests/firezone/firezone.nix
+++ b/nixos/tests/firezone/firezone.nix
@@ -147,7 +147,7 @@ in
             default = true;
             locations."/".extraConfig = ''
               return 200 'greetings from the resource';
-              add_header Content-Type text/plain;
+              default_type text/plain;
             '';
           };
         };

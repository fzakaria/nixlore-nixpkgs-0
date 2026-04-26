From: "Arno Vaara" <arnovaara@kirottu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] doc/keycloak: Addressed the style guide
Date: Sun, 26 Apr 2026 21:03:00 +0000
Message-ID: <513785.patch.037f13c07176@nixpkgs.nixlore.dev>
In-Reply-To: <513785@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785/commits/037f13c07176760cdbc15f5038584961e15b6d5e
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/keycloak.md | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.md b/nixos/modules/services/web-apps/keycloak.md
index c84ede86bac1..7625dfc80ef5 100644
--- a/nixos/modules/services/web-apps/keycloak.md
+++ b/nixos/modules/services/web-apps/keycloak.md
@@ -130,12 +130,11 @@ more information.
 
 ## Secret vault {#module-services-keycloak-vault}
 
-The Keycloak vault is a useful tool for managing secrets, and can easily
-integrate with secret management tools like [sops-nix](https://github.com/Mic92/sops-nix)
-through the file based nature. See the
-[Using a vault section of the Keycloak Server Administration Guide](
+The Keycloak vault can be used to integrate Keycloak with
+secret management tools like [sops-nix](https://github.com/Mic92/sops-nix).
+See the [Using a vault section of the Keycloak Server Administration Guide](
   https://www.keycloak.org/server/vault
-) and the description of the NixOS option for more information.
+) and the description of the NixOS option [](#opt-services.keycloak.vault) for more information.
 
 ## Configuration file settings {#module-services-keycloak-settings}
 

From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/cosmic: add `/share/cosmic-layouts` to pathsToLink
Date: Tue, 30 Sep 2025 20:48:31 +0000
Message-ID: <447578.patch.c4ac7915470e@nixpkgs.nixlore.dev>
In-Reply-To: <447578@nixpkgs.nixlore.dev>
References: <447578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447578/commits/c4ac7915470e21fcd75def6d816174a596b8b855
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/cosmic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index eae24f71eacc..9404f32e2534 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -72,6 +72,7 @@ in
     environment.pathsToLink = [
       "/share/backgrounds"
       "/share/cosmic"
+      "/share/cosmic-layouts"
     ];
     environment.systemPackages = utils.removePackagesByName (
       corePkgs

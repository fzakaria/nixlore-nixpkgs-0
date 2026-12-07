From: "WheelsForReals" <WheelsForReals@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-launcher: fix source hash
Date: Mon, 07 Dec 2026 03:49:59 +0000
Message-ID: <598587.patch.5fd52f1e0805@nixpkgs.nixlore.dev>
In-Reply-To: <598587@nixpkgs.nixlore.dev>
References: <598587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598587/commits/5fd52f1e080575b5ece4f71a172dd1cd445043df
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parallel-launcher/package.nix b/pkgs/by-name/pa/parallel-launcher/package.nix
index 070add6829fe..5cea1a03ebcb 100644
--- a/pkgs/by-name/pa/parallel-launcher/package.nix
+++ b/pkgs/by-name/pa/parallel-launcher/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (
       owner = "parallel-launcher";
       repo = "parallel-launcher";
       tag = reformatVersion finalAttrs.version;
-      hash = "sha256-v6xZWWEVfJO+6xycLECab6njK3pwZtFO7Gg5hoxXQ5s=";
+      hash = "sha256-BEUVIdWvvlygokuZ9/OCY+EFFXCmY1WE1yJqeytfliw=";
     };
 
     patches =

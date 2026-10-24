From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daggerfall-unity: Enable structured attributes
Date: Sat, 24 Oct 2026 19:06:42 +0000
Message-ID: <578435.patch.023217fa1e72@nixpkgs.nixlore.dev>
In-Reply-To: <578435@nixpkgs.nixlore.dev>
References: <578435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578435/commits/023217fa1e729efde177bf6a89d23e8a1b8921df
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daggerfall-unity/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index ed69995db24d..c44e5078dae4 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
   zipVersion = "1.1.1";
   version = "${finalAttrs.zipVersion}-cve-2025";
 
+  __structuredAttrs = true;
+
   src = fetchzip {
     url = "https://github.com/Interkarma/daggerfall-unity/releases/download/v${finalAttrs.version}/dfu_linux_64bit-v${finalAttrs.zipVersion}.zip";
     hash = "sha256-JuhhVLpREM9e9UtlDttvFUhHWpH7Sh79OEo1OM4ggKA=";

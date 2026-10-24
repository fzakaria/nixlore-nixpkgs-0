From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] serious-sam-classic{.-vulkan}: Enable structured attributes and strict dependencies
Date: Sat, 24 Oct 2026 19:13:24 +0000
Message-ID: <578446.patch.0b485142c297@nixpkgs.nixlore.dev>
In-Reply-To: <578446@nixpkgs.nixlore.dev>
References: <578446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578446/commits/0b485142c2970be09527315688ccacc174690d5a
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serious-sam-classic/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/se/serious-sam-classic/package.nix b/pkgs/by-name/se/serious-sam-classic/package.nix
index 12ae5fb92617..e2bab1fa5ee1 100644
--- a/pkgs/by-name/se/serious-sam-classic/package.nix
+++ b/pkgs/by-name/se/serious-sam-classic/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "serious-sam-classic";
   version = "1.10.7";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tx00100xt";
     repo = "SeriousSamClassic";

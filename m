From: "ZeStig" <69384921+zstg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] vicinae: fix formatting
Date: Thu, 09 Oct 2025 02:13:56 +0000
Message-ID: <450147.patch.93874b6a54e7@nixpkgs.nixlore.dev>
In-Reply-To: <450147@nixpkgs.nixlore.dev>
References: <450147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450147/commits/93874b6a54e78a50333faac4320fe8110dd6db66
X-GitHub-Login: zstg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index ad7bf94c9d1b..6e60f70ca37a 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -30,7 +30,7 @@ let
     repo = "vicinae";
     tag = "v0.14.3";
     hash = "sha256-cVzfx3S/no3Wdp7fnjiOuqEJ2p3rXcBIxHjOalZkK08=";
-};
+  };
   apiDeps = fetchNpmDeps {
     src = "${_src}/typescript/api";
     hash = "sha256-dSHEzw15lSRRbldl9PljuWFf2htdG+HgSeKPAB88RBg=";

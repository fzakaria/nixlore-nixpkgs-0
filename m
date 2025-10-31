From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] bant: update deps hash for bazel_7 7.7.2
Date: Fri, 31 Oct 2025 18:53:35 +0000
Message-ID: <457326.patch.f82e8e6cb245@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/f82e8e6cb245c6fa934005b46c7a74fe29ad78d5
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ba/bant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
index 94fe3c4ac270..64707e9d8fce 100644
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -50,8 +50,8 @@ buildBazelPackage rec {
     '';
     hash =
       {
-        aarch64-linux = "sha256-E70F3D7HGsyV0bPd0zbRTytx1UCHyEuNKObaG2eRy8A=";
-        x86_64-linux = "sha256-E9XAKrt16DOAne3/wY9PwWIM61YX0fWs8x1hqF3YJSU=";
+        aarch64-linux = "sha256-FvsIn1pIxPzhp5G6rUylPCIjBfPI6x7Mqz0Ixd/z58s=";
+        x86_64-linux = "sha256-zEr8t1QNV9nIO2U+WevsE1GfY7Qp65Os/TLnVPdlFtg=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };

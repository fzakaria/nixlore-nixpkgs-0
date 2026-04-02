From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] bant: update bazel_7 deps fod
Date: Thu, 02 Apr 2026 19:50:00 +0000
Message-ID: <506108.patch.06d0c3e55c03@nixpkgs.nixlore.dev>
In-Reply-To: <506108@nixpkgs.nixlore.dev>
References: <506108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506108/commits/06d0c3e55c03140d72aa7b0b3e27bb04636b6070
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
index 3a1f25d3a62e..bf54ed38071f 100644
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -50,8 +50,8 @@ buildBazelPackage rec {
     '';
     hash =
       {
-        aarch64-linux = "sha256-E70F3D7HGsyV0bPd0zbRTytx1UCHyEuNKObaG2eRy8A=";
-        x86_64-linux = "sha256-E9XAKrt16DOAne3/wY9PwWIM61YX0fWs8x1hqF3YJSU=";
+        aarch64-linux = "sha256-N32op24QDOsQfTdXgV6dtl1EStr8hLtH2PYpyvEjdlc=";
+        x86_64-linux = "sha256-0qNY8vbM2Bre/380rVBOw3rGIKLI2H+g7bah/ihQuNU=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };

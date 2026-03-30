From: "a.khasanshin" <a.khasanshin@cs.money>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] reference-update: repin envoy deps hash
Date: Mon, 30 Mar 2026 13:39:58 +0000
Message-ID: <505002.patch.e42874866735@nixpkgs.nixlore.dev>
In-Reply-To: <505002@nixpkgs.nixlore.dev>
References: <505002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505002/commits/e42874866735b6697769c2b092d6d37f9fb4f3aa
X-GitHub-Login: akhasanshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the x86_64-linux envoy deps hash so fixed-output fetching matches the current Bazel dependency archive for the pomerium branch.

Made-with: Cursor
---
 pkgs/by-name/en/envoy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 9e98881d01da..a0c402fb1bf8 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -49,7 +49,7 @@ let
       depsHash
     else
       {
-        x86_64-linux = "sha256-ty429bQBZRNKMWsjUUv07ICrq5d4FjR1zjtO+nbbqiA=";
+        x86_64-linux = "sha256-X77IM7D6dijR3jJp1QIHZUXc5Vko0jaQAOKx+EBW97Q=";
         aarch64-linux = "sha256-59sY+bpGsKMDthcj+jw00WhN+vsP5MOTXy0m8HJxebM=";
       }
       .${stdenv.system} or (throw "unsupported system ${stdenv.system}");

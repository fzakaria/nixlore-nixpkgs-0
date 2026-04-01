From: "Vlad Petrov" <ejiek@tpobeh.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy: 1.36.5 dependencies hash update
Date: Wed, 01 Apr 2026 17:07:06 +0000
Message-ID: <505745.patch.e18f5fd91614@nixpkgs.nixlore.dev>
In-Reply-To: <505745@nixpkgs.nixlore.dev>
References: <505745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505745/commits/e18f5fd91614f68e552240204ce25a9b4acd93a3
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envoy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 9e98881d01da..58486835903b 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -49,7 +49,7 @@ let
       depsHash
     else
       {
-        x86_64-linux = "sha256-ty429bQBZRNKMWsjUUv07ICrq5d4FjR1zjtO+nbbqiA=";
+        x86_64-linux = "sha256-dQpkB4jRfJOB14AO5ynoL3VObI1af7nTI3vbMr5N6/g=";
         aarch64-linux = "sha256-59sY+bpGsKMDthcj+jw00WhN+vsP5MOTXy0m8HJxebM=";
       }
       .${stdenv.system} or (throw "unsupported system ${stdenv.system}");

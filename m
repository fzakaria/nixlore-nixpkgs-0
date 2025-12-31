From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_7: fix bazelDeps hash
Date: Wed, 31 Dec 2025 16:54:49 +0000
Message-ID: <475668.patch.e939dca0f93e@nixpkgs.nixlore.dev>
In-Reply-To: <475668@nixpkgs.nixlore.dev>
References: <475668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475668/commits/e939dca0f93edde5a85c3e654cb089adfb7a2908
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-yKy6IBIkjvN413kFMgkWCH3jAgF5AdpxrVnQyhgfWPA= -> sha256-NeIuu+m9yVdjI/uW/zDJCTG4BhMDPN34FJp5LUV+Ejs=
---
 pkgs/by-name/ba/bazel_7/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bazel_7/package.nix b/pkgs/by-name/ba/bazel_7/package.nix
index 13ea1b2659d0..4c904f05408d 100644
--- a/pkgs/by-name/ba/bazel_7/package.nix
+++ b/pkgs/by-name/ba/bazel_7/package.nix
@@ -246,7 +246,7 @@ let
       outputHashMode = "recursive";
       outputHash =
         if stdenv.hostPlatform.system == "x86_64-linux" then
-          "sha256-yKy6IBIkjvN413kFMgkWCH3jAgF5AdpxrVnQyhgfWPA="
+          "sha256-NeIuu+m9yVdjI/uW/zDJCTG4BhMDPN34FJp5LUV+Ejs="
         else if stdenv.hostPlatform.system == "aarch64-linux" then
           "sha256-NW/JMVC7k2jBW+d8syMl9L5tDB7SQENJtlMFjAKascI="
         else if stdenv.hostPlatform.system == "aarch64-darwin" then

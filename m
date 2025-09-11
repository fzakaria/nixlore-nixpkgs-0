From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] llama-cpp: add booxter as maintainer
Date: Thu, 11 Sep 2025 22:34:40 +0000
Message-ID: <442216.patch.8e99f421475e@nixpkgs.nixlore.dev>
In-Reply-To: <442216@nixpkgs.nixlore.dev>
References: <442216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442216/commits/8e99f421475e3c189a5ef35e5f5f3021a3d4d017
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already maintain llama-cpp-python and I have some awareness of
llama-cpp build system, as well as contributed some patches for Metal
supportto ggml. I'd like to be notified about updates to confirm Darwin
is not broken.
---
 pkgs/by-name/ll/llama-cpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 4b259bf9dad2..c3ae8e1dc0c7 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -195,6 +195,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "llama";
     maintainers = with lib.maintainers; [
+      booxter
       dit7ya
       philiptaron
       xddxdd

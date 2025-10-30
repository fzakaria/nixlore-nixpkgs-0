From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kompose: add meta.changelog
Date: Thu, 30 Oct 2025 18:22:06 +0000
Message-ID: <457056.patch.6ec725f40cee@nixpkgs.nixlore.dev>
In-Reply-To: <457056@nixpkgs.nixlore.dev>
References: <457056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457056/commits/6ec725f40ceef841c8e3c8bd92eabb3db7288e3a
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kompose/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ko/kompose/package.nix b/pkgs/by-name/ko/kompose/package.nix
index 35405c3641f6..45e6de428110 100644
--- a/pkgs/by-name/ko/kompose/package.nix
+++ b/pkgs/by-name/ko/kompose/package.nix
@@ -49,6 +49,7 @@ buildGoModule (finalAttrs: {
     description = "Tool to help users who are familiar with docker-compose move to Kubernetes";
     mainProgram = "kompose";
     homepage = "https://kompose.io";
+    changelog = "https://github.com/kubernetes/kompose/releases/tag/${finalAttrs.src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [
       thpham

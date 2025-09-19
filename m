From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] miniflux: add `meta.changelog`
Date: Fri, 19 Sep 2025 15:52:12 +0000
Message-ID: <444381.patch.a7170c6d0a09@nixpkgs.nixlore.dev>
In-Reply-To: <444381@nixpkgs.nixlore.dev>
References: <444381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444381/commits/a7170c6d0a09d100edf567aee0042ffa41fd3924
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8356c8b85581a0aae70f9c859e6f4fbbe9f1fe5d)
---
 pkgs/by-name/mi/miniflux/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
index 35d1b321ab34..190b50d5847c 100644
--- a/pkgs/by-name/mi/miniflux/package.nix
+++ b/pkgs/by-name/mi/miniflux/package.nix
@@ -42,6 +42,7 @@ buildGoModule (finalAttrs: {
 
   meta = with lib; {
     description = "Minimalist and opinionated feed reader";
+    changelog = "https://miniflux.app/releases/${finalAttrs.version}.html";
     homepage = "https://miniflux.app/";
     license = licenses.asl20;
     maintainers = with maintainers; [

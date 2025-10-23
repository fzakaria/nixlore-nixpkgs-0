From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] prometheus: Add jpds to maintainers
Date: Thu, 23 Oct 2025 13:33:00 +0000
Message-ID: <454900.patch.985b1f40a8b5@nixpkgs.nixlore.dev>
In-Reply-To: <454900@nixpkgs.nixlore.dev>
References: <454900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454900/commits/985b1f40a8b54dcb195c73a60b5bce6614806a59
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index 7390976c5c9b..68d0a2591338 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -199,6 +199,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       fpletz
       Frostman
+      jpds
     ];
     mainProgram = "prometheus";
   };

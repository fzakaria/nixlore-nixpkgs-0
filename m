From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add debtquity
Date: Sun, 01 Mar 2026 01:29:21 +0000
Message-ID: <495383.patch.f9fa6e6facc2@nixpkgs.nixlore.dev>
In-Reply-To: <495383@nixpkgs.nixlore.dev>
References: <495383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495383/commits/f9fa6e6facc2a8137b8aaa71e749061ea47cd65a
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self to maintainers list for ory
---
 pkgs/by-name/or/ory/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/or/ory/package.nix b/pkgs/by-name/or/ory/package.nix
index 6dd0f86d3170..32b43bbc8c62 100644
--- a/pkgs/by-name/or/ory/package.nix
+++ b/pkgs/by-name/or/ory/package.nix
@@ -54,6 +54,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       luleyleo
       nicolas-goudry
+      debtquity
     ];
   };
 })

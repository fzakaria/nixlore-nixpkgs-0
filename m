From: "Thomas Bemme" <thomas.bemme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf-unwrapped: add thbemme to maintainers
Date: Thu, 18 Jun 2026 17:49:02 +0000
Message-ID: <533049.patch.193d26e6fde2@nixpkgs.nixlore.dev>
In-Reply-To: <533049@nixpkgs.nixlore.dev>
References: <533049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533049/commits/193d26e6fde25eba87ab28900da4a095e0420390
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c09e94506136a59310b0c85466d6d171b52626b1)
---
 pkgs/by-name/li/librewolf-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index c6384d64ce5a..896157af360f 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -32,6 +32,7 @@ in
       dwrege
       fpletz
       hythera
+      thbemme
     ];
     platforms = lib.platforms.unix;
     broken = stdenv.buildPlatform.is32bit;

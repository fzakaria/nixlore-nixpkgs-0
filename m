From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] signal-desktop-bin: adopt by eclairevoyant
Date: Tue, 20 Jan 2026 13:00:43 +0000
Message-ID: <481943.patch.cfedec0a14f2@nixpkgs.nixlore.dev>
In-Reply-To: <481943@nixpkgs.nixlore.dev>
References: <481943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481943/commits/cfedec0a14f2d518321978bd2fc86803a52922de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89d91693897d56bbc6c5599fa44237732eab8c74)
---
 pkgs/by-name/si/signal-desktop-bin/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 98b6d389f467..c31ca2b3e46f 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -296,6 +296,7 @@ stdenv.mkDerivation rec {
       lib.licenses.mit # emoji-data
     ];
     maintainers = with lib.maintainers; [
+      eclairevoyant
       mic92
       equirosa
       urandom

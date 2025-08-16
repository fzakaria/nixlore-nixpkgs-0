From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gnuradio: Remove TODO at disallowedReferences
Date: Sat, 16 Aug 2025 19:29:09 +0000
Message-ID: <434298.patch.247726e870e5@nixpkgs.nixlore.dev>
In-Reply-To: <434298@nixpkgs.nixlore.dev>
References: <434298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434298/commits/247726e870e589852ac682bd5d927762357ebc3a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behavior has been established for a long time, and we can be
confident it is good.
---
 pkgs/applications/radio/gnuradio/shared.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/radio/gnuradio/shared.nix b/pkgs/applications/radio/gnuradio/shared.nix
index 0488393bc989..7bd1c364b83e 100644
--- a/pkgs/applications/radio/gnuradio/shared.nix
+++ b/pkgs/applications/radio/gnuradio/shared.nix
@@ -72,7 +72,6 @@ in
     )
   ) featuresInfo;
   disallowedReferences = [
-    # TODO: Should this be conditional?
     stdenv.cc
     stdenv.cc.cc
   ]

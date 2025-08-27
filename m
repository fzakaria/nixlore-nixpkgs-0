From: =?utf-8?q?Jamer_Jos=C3=A9?= <jamerrq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bumblebee-status: update mantainer
Date: Wed, 27 Aug 2025 05:01:01 +0000
Message-ID: <437391.patch.f899cb6c28cb@nixpkgs.nixlore.dev>
In-Reply-To: <437391@nixpkgs.nixlore.dev>
References: <437391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437391/commits/f899cb6c28cbfadc5d56fb8ac18a528265119cfd
X-GitHub-Login: jamerrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

miss to edit in #433914
---
 .../window-managers/i3/bumblebee-status/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/bumblebee-status/default.nix b/pkgs/applications/window-managers/i3/bumblebee-status/default.nix
index c847a8a8f313..afff06423316 100644
--- a/pkgs/applications/window-managers/i3/bumblebee-status/default.nix
+++ b/pkgs/applications/window-managers/i3/bumblebee-status/default.nix
@@ -79,6 +79,6 @@ python3.pkgs.buildPythonPackage {
     mainProgram = "bumblebee-status";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ augustebaum ];
+    maintainers = with maintainers; [ jamerrq ];
   };
 }

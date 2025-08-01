From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: Enable strict shell checks in tests
Date: Fri, 01 Aug 2025 08:56:54 +0000
Message-ID: <430062.patch.5e86203316c9@nixpkgs.nixlore.dev>
In-Reply-To: <430062@nixpkgs.nixlore.dev>
References: <430062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430062/commits/5e86203316c9d5b2aca43fcd76b6cad2350d9fa3
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #373166.
---
 nixos/tests/renovate.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/renovate.nix b/nixos/tests/renovate.nix
index d6adb3f76801..94974b00fd07 100644
--- a/nixos/tests/renovate.nix
+++ b/nixos/tests/renovate.nix
@@ -30,8 +30,7 @@
         enable = true;
         settings.server.HTTP_PORT = 3000;
       };
-      # Uncomment the next line to lint service scripts (Note: breaks VM startup; see #373166)
-      #systemd.enableStrictShellChecks = true;
+      systemd.enableStrictShellChecks = true;
     };
 
   testScript = ''

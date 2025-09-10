From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] home-assistant-custom-components.solis-sensor: remove `jnsgruk` from maintainers
Date: Wed, 10 Sep 2025 13:47:42 +0000
Message-ID: <441778.patch.6643c14a2fd9@nixpkgs.nixlore.dev>
In-Reply-To: <441778@nixpkgs.nixlore.dev>
References: <441778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441778/commits/6643c14a2fd971a7b6e04c377671a75ff81a29ca
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/solis-sensor/package.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix b/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix
index 2f5440bd6051..f5a83ee9965b 100644
--- a/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix
@@ -29,6 +29,6 @@ buildHomeAssistantComponent rec {
     changelog = "https://github.com/hultenvp/solis-sensor/releases/tag/v${version}";
     homepage = "https://github.com/hultenvp/solis-sensor";
     license = licenses.asl20;
-    maintainers = with maintainers; [ jnsgruk ];
+    maintainers = with maintainers; [ ];
   };
 }

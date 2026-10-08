From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.opendisplay: relax py-opendisplay requirement
Date: Thu, 08 Oct 2026 17:36:52 +0000
Message-ID: <571807.patch.3a98d1ad77bf@nixpkgs.nixlore.dev>
In-Reply-To: <571807@nixpkgs.nixlore.dev>
References: <571807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571807/commits/3a98d1ad77bf93ae45bea77bf2c878c3aa77fd7b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/opendisplay/package.nix     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix b/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
index 353d7a03086a..8c936bff4f2e 100644
--- a/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
@@ -53,6 +53,7 @@ buildHomeAssistantComponent (finalAttrs: {
   ++ qrcode.optional-dependencies.pil;
 
   ignoreVersionRequirement = [
+    "py-opendisplay"
     "qrcode"
     "websocket-client"
   ];

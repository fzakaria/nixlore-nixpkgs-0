From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/pantheon: add elementary-maps
Date: Wed, 01 Oct 2025 04:06:11 +0000
Message-ID: <447636.patch.843fa0fa2857@nixpkgs.nixlore.dev>
In-Reply-To: <447636@nixpkgs.nixlore.dev>
References: <447636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447636/commits/843fa0fa28579ec26a79450a7edf96e3ba303e16
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/pantheon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index 2384cda86c50..5b24304b4993 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -321,6 +321,7 @@ in
             elementary-code
             elementary-files
             elementary-mail
+            elementary-maps
             elementary-music
             elementary-photos
             elementary-screenshot

From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/google-chrome: set meta.maintainers
Date: Thu, 12 Nov 2026 19:11:38 +0000
Message-ID: <587316.patch.240b4f876cb8@nixpkgs.nixlore.dev>
In-Reply-To: <587316@nixpkgs.nixlore.dev>
References: <587316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587316/commits/240b4f876cb899d26e3e35a57cf65415f9f180b9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/google-chrome.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/google-chrome.nix b/nixos/modules/programs/google-chrome.nix
index acc298b56cf7..b2acc50bca0d 100644
--- a/nixos/modules/programs/google-chrome.nix
+++ b/nixos/modules/programs/google-chrome.nix
@@ -9,6 +9,8 @@ let
   cfg = config.programs.google-chrome;
 in
 {
+  meta = { inherit (pkgs.google-chrome.meta) maintainers; };
+
   options.programs.google-chrome = {
     enable = lib.mkEnableOption "Google Chrome browser";
     package = lib.mkPackageOption pkgs "google-chrome" { };

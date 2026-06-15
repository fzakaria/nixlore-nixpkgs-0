From: "Fernando Ayats" <fayats@bsc.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: remove explicit defaults for graphroot and runroot
Date: Mon, 15 Jun 2026 09:22:33 +0000
Message-ID: <531937.patch.6c5925dc2c15@nixpkgs.nixlore.dev>
In-Reply-To: <531937@nixpkgs.nixlore.dev>
References: <531937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531937/commits/6c5925dc2c151ee3da8fc14d7c668ca31c97a152
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 6386a57079f2..3e35887eba62 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -127,8 +127,6 @@ in
 
     virtualisation.containers.storage.settings.storage = {
       driver = lib.mkDefault "overlay";
-      graphroot = lib.mkDefault "/var/lib/containers/storage";
-      runroot = lib.mkDefault "/run/containers/storage";
     };
 
     environment.etc = {

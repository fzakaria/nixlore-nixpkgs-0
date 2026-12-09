From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/vmalert: add maintainer
Date: Wed, 09 Dec 2026 03:39:40 +0000
Message-ID: <599683.patch.8e5c9cb9eee0@nixpkgs.nixlore.dev>
In-Reply-To: <599683@nixpkgs.nixlore.dev>
References: <599683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599683/commits/8e5c9cb9eee0b32e96f64a23c10aae68508b5aa4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/vmalert.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/vmalert.nix b/nixos/modules/services/monitoring/vmalert.nix
index 6dc6a6dc6043..fc700227ad33 100644
--- a/nixos/modules/services/monitoring/vmalert.nix
+++ b/nixos/modules/services/monitoring/vmalert.nix
@@ -40,6 +40,8 @@ let
   enabledInstances = lib.filterAttrs (name: conf: conf.enable) config.services.vmalert.instances;
 in
 {
+  meta.maintainers = [ lib.maintainers.zowoq ];
+
   imports = [
     (lib.mkRenamedOptionModule
       [ "services" "vmalert" "enable" ]

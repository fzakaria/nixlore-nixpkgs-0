From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] influxdb: add aciceri to maintainers
Date: Mon, 02 Feb 2026 08:15:46 +0000
Message-ID: <486196.patch.91ce3d8a0285@nixpkgs.nixlore.dev>
In-Reply-To: <486196@nixpkgs.nixlore.dev>
References: <486196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486196/commits/91ce3d8a0285dd823f2c92d12b8d935501a7bb35
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/influxdb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
index 629e5bc4f4f3..963e1ca74a31 100644
--- a/pkgs/servers/nosql/influxdb/default.nix
+++ b/pkgs/servers/nosql/influxdb/default.nix
@@ -100,6 +100,7 @@ buildGoModule rec {
     license = lib.licenses.mit;
     homepage = "https://influxdata.com/";
     maintainers = with lib.maintainers; [
+      aciceri
       offline
       zimbatm
     ];

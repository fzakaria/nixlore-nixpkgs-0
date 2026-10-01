From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix74.plugins.nvidia-gpu: Fix a little mistake from #567440
Date: Thu, 01 Oct 2026 08:16:27 +0000
Message-ID: <568930.patch.23b3ef2183ee@nixpkgs.nixlore.dev>
In-Reply-To: <568930@nixpkgs.nixlore.dev>
References: <568930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568930/commits/23b3ef2183ee0ab432d4da9d87a2ffe88e8dc9b9
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d625247bf874..3184c0504b4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7524,8 +7524,6 @@ with pkgs;
       mongodb =
         (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/mongodb.nix { }).${version};
       mssql = (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/mssql.nix { }).${version};
-      nvidia-gpu =
-        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/nvidia-gpu.nix { }).${version};
       postgresql =
         (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/postgresql.nix { }).${version};
     };

From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/66] linux/common-config: enable XFRM_STATISTICS
Date: Mon, 30 Nov 2026 12:37:22 +0000
Message-ID: <595541.patch.a25a3b14af72@nixpkgs.nixlore.dev>
In-Reply-To: <595541@nixpkgs.nixlore.dev>
References: <595541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595541/commits/a25a3b14af72dd30a2d54fc0deaf3712c9179a14
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 3ef913b68ebb..a1cdd14eb73f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -386,6 +386,9 @@ let
       INET_ESPINTCP = yes;
       INET6_ESPINTCP = yes;
 
+      # IPsec error counters in /proc/net/xfrm_stat
+      XFRM_STATISTICS = yes;
+
       # enable multipath-tcp
       MPTCP = yes;
       MPTCP_IPV6 = yes;

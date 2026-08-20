From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {openobserve,openobserve-ee}: add kashw2 as a maintainer
Date: Thu, 20 Aug 2026 00:38:47 +0000
Message-ID: <554540.patch.15fb201c8d81@nixpkgs.nixlore.dev>
In-Reply-To: <554540@nixpkgs.nixlore.dev>
References: <554540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554540/commits/15fb201c8d813776f22fa23430c96cd0846bc14f
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openobserve/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index ed3caf139779..7fc9117fe872 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -31,6 +31,7 @@ let
     mainProgram = "openobserve";
     maintainers = with lib.maintainers; [
       happysalada
+      kashw2
     ];
   };
 in

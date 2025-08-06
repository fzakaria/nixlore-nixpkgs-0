From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qmplay2: remove fetchSubmodules
Date: Wed, 06 Aug 2025 09:55:06 +0000
Message-ID: <431405.patch.be02b28bbd35@nixpkgs.nixlore.dev>
In-Reply-To: <431405@nixpkgs.nixlore.dev>
References: <431405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431405/commits/be02b28bbd354c117a3fec81ec31dc332b43e582
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are already fetching submodules directly (https://github.com/NixOS/nixpkgs/commit/365e7e5d07f3b2962ab87ed28fcf74204577a712); there is no need to use fetchSubmodules.
---
 pkgs/by-name/qm/qmplay2/sources.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
index 2ddfe376a38b..0e1ce2b25c9e 100644
--- a/pkgs/by-name/qm/qmplay2/sources.nix
+++ b/pkgs/by-name/qm/qmplay2/sources.nix
@@ -12,7 +12,6 @@
           repo = "QMPlay2";
           tag = self.version;
           hash = "sha256-Of/zEQ6o2J/wXfAoY10IPtCaMaSk8ux8L6MrimeMWVA=";
-          fetchSubmodules = true;
         };
       };
     in

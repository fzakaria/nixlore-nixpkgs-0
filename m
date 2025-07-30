From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udiskie: Add mainProgram
Date: Wed, 30 Jul 2025 05:58:10 +0000
Message-ID: <429533.patch.b890d61ecb09@nixpkgs.nixlore.dev>
In-Reply-To: <429533@nixpkgs.nixlore.dev>
References: <429533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429533/commits/b890d61ecb090682323a4bd175961b7d93a1f8cf
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defines the mainProgram of udiskie to be itself. Changing to allow
home-manager to create a more general systemd user service
---
 pkgs/by-name/ud/udiskie/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
index 1031709ff3e8..c164414d3881 100644
--- a/pkgs/by-name/ud/udiskie/package.nix
+++ b/pkgs/by-name/ud/udiskie/package.nix
@@ -108,5 +108,6 @@ python3Packages.buildPythonApplication rec {
     '';
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
+    mainProgram = "udiskie";
   };
 }

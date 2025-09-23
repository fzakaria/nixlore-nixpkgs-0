From: "Ciznia" <gabriel.hosquet@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.wakatime.vscode-wakatime: adopt
Date: Tue, 23 Sep 2025 19:26:40 +0000
Message-ID: <445624.patch.8d3003f838c0@nixpkgs.nixlore.dev>
In-Reply-To: <445624@nixpkgs.nixlore.dev>
References: <445624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445624/commits/8d3003f838c065c1fe82284f6f66b1013983d364
X-GitHub-Login: Ciznia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/WakaTime.vscode-wakatime/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix b/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix
index cc46b3edcb48..b520cce8670a 100644
--- a/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix
@@ -17,5 +17,6 @@ buildVscodeMarketplaceExtension {
       from your programming activity
     '';
     license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ cizniarova ];
   };
 }

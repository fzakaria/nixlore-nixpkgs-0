From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mheard for mock tnc
Date: Fri, 05 Sep 2025 15:45:38 +0000
Message-ID: <440454.patch.8e325d26f528@nixpkgs.nixlore.dev>
In-Reply-To: <440454@nixpkgs.nixlore.dev>
References: <440454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440454/commits/8e325d26f5283d37e3c43759c5882b6787a53627
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ax25.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/ax25.nix b/nixos/tests/ax25.nix
index 085cada23d69..33af75d926a5 100644
--- a/nixos/tests/ax25.nix
+++ b/nixos/tests/ax25.nix
@@ -42,6 +42,7 @@ let
       before = [
         "ax25-kissattach-${port}.service"
         "axlisten.service"
+        "mheard.service"
       ];
       after = [ "network.target" ];
       serviceConfig = {

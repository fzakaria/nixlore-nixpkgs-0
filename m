From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/znc: add password tip
Date: Tue, 28 Apr 2020 16:37:58 +0000
Message-ID: <86226.patch.7d8139da6a4e@nixpkgs.nixlore.dev>
In-Reply-To: <86226@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226/commits/7d8139da6a4e2d08bb8d6531ddc13081e062295f
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/znc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
index 327b5ac298a8..47899f8753ff 100644
--- a/nixos/modules/services/networking/znc/default.nix
+++ b/nixos/modules/services/networking/znc/default.nix
@@ -177,6 +177,8 @@ in
                   "##linux" = { Disabled = true; };
                 };
               };
+              # generate password with
+              # nix-shell -p znc --run "znc --makepass"
               Pass.password = {
                 Method = "sha256";
                 Hash = "e2ce303c7ea75c571d80d8540a8699b46535be6a085be3414947d638e48d9e93";

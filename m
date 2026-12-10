From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] nixos/znc: add password tip
Date: Thu, 10 Dec 2026 17:36:43 +0000
Message-ID: <600436.patch.b63a0c611274@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/b63a0c6112747cf276db5d0f024abcdea8413e3f
X-GitHub-Login: bfortz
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

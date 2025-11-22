From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses.x11NoPermitPersons: add
Date: Sat, 22 Nov 2025 21:31:40 +0000
Message-ID: <464106.patch.7e68960d7ca1@nixpkgs.nixlore.dev>
In-Reply-To: <464106@nixpkgs.nixlore.dev>
References: <464106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464106/commits/7e68960d7ca1b5a78352d5b3786a3409f832e809
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 5dcf1a781f4f..b67421054e8b 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1520,6 +1520,11 @@ lib.mapAttrs mkLicense (
       fullName = "X11 License";
     };
 
+    x11NoPermitPersons = {
+      spdxId = "X11-no-permit-persons";
+      fullName = "X11 no permit persons clause";
+    };
+
     xerox = {
       spdxId = "Xerox";
       fullName = "Xerox License";

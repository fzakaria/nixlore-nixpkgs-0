From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/tests/audit: reduce log level to reduce spam
Date: Fri, 29 Aug 2025 16:46:52 +0000
Message-ID: <438316.patch.53b59eeee49b@nixpkgs.nixlore.dev>
In-Reply-To: <438316@nixpkgs.nixlore.dev>
References: <438316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438316/commits/53b59eeee49b310d7f574002064a3ddd0ab52840
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/opensnitch.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/opensnitch.nix b/nixos/tests/opensnitch.nix
index 4a62bbb1e8c2..14689adf47a4 100644
--- a/nixos/tests/opensnitch.nix
+++ b/nixos/tests/opensnitch.nix
@@ -33,7 +33,7 @@ in
           enable = true;
           settings.DefaultAction = "deny";
           settings.ProcMonitorMethod = m;
-          settings.LogLevel = 0;
+          settings.LogLevel = 1;
         };
       }
     ) monitorMethods
@@ -46,7 +46,7 @@ in
           enable = true;
           settings.DefaultAction = "deny";
           settings.ProcMonitorMethod = m;
-          settings.LogLevel = 0;
+          settings.LogLevel = 1;
           rules = {
             curl = {
               name = "curl";

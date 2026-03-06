From: "cashmere" <cashmere@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sshpiper: use runTest instead of handleTest
Date: Fri, 06 Mar 2026 03:50:16 +0000
Message-ID: <497076.patch.ae0ec96f91f5@nixpkgs.nixlore.dev>
In-Reply-To: <497076@nixpkgs.nixlore.dev>
References: <497076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497076/commits/ae0ec96f91f52a0bbd4d50865645463ee09feb26
X-GitHub-Login: cashmeredev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1d58e4822aaa..448a1e96d931 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1500,7 +1500,7 @@ in
   squid = runTest ./squid.nix;
   ssh-agent-auth = runTest ./ssh-agent-auth.nix;
   ssh-audit = runTest ./ssh-audit.nix;
-  sshpiper = handleTest ./sshpiper.nix { };
+  sshpiper = runTest ./sshpiper.nix;
   sshwifty = runTest ./web-apps/sshwifty/default.nix;
   sslh = handleTest ./sslh.nix { };
   sssd-ldap = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-ldap.nix { };

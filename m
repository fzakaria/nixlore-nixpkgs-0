From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixosTests.dovecot: set dovecot_{config,storage}_version
Date: Mon, 16 Mar 2026 02:04:25 +0000
Message-ID: <500271.patch.c52bb71f0cbf@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271/commits/c52bb71f0cbfb5a996f9c6eb311e5bb60b6caedd
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/dovecot.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/dovecot.nix b/nixos/tests/dovecot.nix
index 2d1e481a7f38..e85512602f20 100644
--- a/nixos/tests/dovecot.nix
+++ b/nixos/tests/dovecot.nix
@@ -12,6 +12,8 @@
       services.dovecot2 = {
         enable = true;
         settings = {
+          dovecot_config_version = dovecot.version;
+          dovecot_storage_version = dovecot.version;
           protocols = [
             "imap"
             "pop3"

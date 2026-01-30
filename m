From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/62] nixos-install: document --closure in man page
Date: Fri, 30 Jan 2026 10:46:33 +0000
Message-ID: <485288.patch.0daa5f571569@nixpkgs.nixlore.dev>
In-Reply-To: <485288@nixpkgs.nixlore.dev>
References: <485288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485288/commits/0daa5f57156910b8534ef624b54a342ac8cde5b4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-install/nixos-install.8 | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.8 b/pkgs/by-name/ni/nixos-install/nixos-install.8
index e1af90a37d76..2e7edd8d641e 100644
--- a/pkgs/by-name/ni/nixos-install/nixos-install.8
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.8
@@ -12,7 +12,7 @@
 .Op Fl -verbose | v
 .Op Fl I Ar path
 .Op Fl -root Ar root
-.Op Fl -system Ar path
+.Op Fl -system | -closure Ar path
 .Op Fl -flake Ar flake-uri
 .Op Fl -file | f Ar path
 .Op Fl -attr | A Ar attrPath
@@ -94,8 +94,8 @@ Defaults to
 .Ar root
 as the root of the NixOS installation.
 .
-.It Fl -system Ar path
-If this option is provided,
+.It Fl -system Ar path , Fl -closure Ar path
+If one of those options is provided,
 .Nm
 will install the specified closure rather than attempt to build one from
 .Pa /mnt/etc/nixos/configuration.nix Ns

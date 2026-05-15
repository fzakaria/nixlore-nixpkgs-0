From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.Net{Cmd,Config,Domain,FTP,FTPdataconn,Netrc,NNTP,POP3,Time}: add missing libnet modules to self.libnet
Date: Fri, 15 May 2026 16:41:47 +0000
Message-ID: <520552.patch.50eb08f07956@nixpkgs.nixlore.dev>
In-Reply-To: <520552@nixpkgs.nixlore.dev>
References: <520552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520552/commits/50eb08f079565eaeebbb18c13e13bb962df983ae
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a2a671c0d19b..02391b080970 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39683,8 +39683,17 @@ with self;
   LWPProtocolhttps = self.LWPProtocolHttps;
   LWPUserAgent = self.LWP;
   MIMEtools = self.MIMETools;
+  NetCmd = self.libnet;
+  NetConfig = self.libnet;
+  NetDomain = self.libnet;
+  NetFTP = self.libnet;
+  NetFTPdataconn = self.libnet;
   NetLDAP = self.perlldap;
+  NetNetrc = self.libnet;
+  NetNNTP = self.libnet;
+  NetPOP3 = self.libnet;
   NetSMTP = self.libnet;
+  NetTime = self.libnet;
   OLEStorageLight = self.OLEStorage_Lite; # For backwards compatibility. Please use OLEStorage_Lite instead.
   ParseCPANMeta = self.CPANMeta;
   TestMoose = self.Moose;

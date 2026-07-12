From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] thunderbird-bin: clean up after `x86_64-darwin` drop
Date: Sun, 12 Jul 2026 20:02:28 +0000
Message-ID: <541168.patch.65350d3600ce@nixpkgs.nixlore.dev>
In-Reply-To: <541168@nixpkgs.nixlore.dev>
References: <541168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541168/commits/65350d3600ce71d4860c0584e9257efdc9fabe1f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/thunderbird-bin/default.nix           | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index 601ead626005..004c91f93cfc 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -39,7 +39,6 @@ let
 
   mozillaPlatforms = {
     x86_64-linux = "linux-x86_64";
-    # bundles are universal and can be re-used for both darwin architectures
     aarch64-darwin = "mac";
   };
 

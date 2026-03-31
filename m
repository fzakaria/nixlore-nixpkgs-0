From: "Mel" <mel@rnrd.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] datadog-agent: add mel to maintainers
Date: Tue, 31 Mar 2026 05:37:42 +0000
Message-ID: <505193.patch.812867e5a672@nixpkgs.nixlore.dev>
In-Reply-To: <505193@nixpkgs.nixlore.dev>
References: <505193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505193/commits/812867e5a672dedba4b3b0f0caa4babc2a77c994
X-GitHub-Login: melnary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mel <mel@rnrd.eu>
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 728424343fcc..a85489e75bbb 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -145,6 +145,7 @@ buildGoModule rec {
     homepage = "https://www.datadoghq.com";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
+      mel
       thoughtpolice
     ];
   };

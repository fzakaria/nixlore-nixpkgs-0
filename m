From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/77] grafana: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:58:55 +0000
Message-ID: <541166.patch.f4f71222f486@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/f4f71222f4869d1e980490a014f5c4f91b06d29c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
index 34638be8d264..1e28cab67df2 100755
--- a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
+++ b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
@@ -41,6 +41,5 @@ if echo "$api_response" | jq -e '.packages | select(length == 1) | .any' > /dev/
 else
     update "linux-amd64" "x86_64-linux"
     update "linux-arm64" "aarch64-linux"
-    update "darwin-amd64" "x86_64-darwin"
     update "darwin-arm64" "aarch64-darwin"
 fi

From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/suricata: add new dnp3 rules to default blacklist
Date: Mon, 17 Aug 2026 18:33:47 +0000
Message-ID: <553682.patch.b9862f42712b@nixpkgs.nixlore.dev>
In-Reply-To: <553682@nixpkgs.nixlore.dev>
References: <553682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553682/commits/b9862f42712bf05961faa6fba8c0397a8d585029
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added new rules for dnp3, causing the daemon to fail on rule
evaluation again.
---
 nixos/modules/services/networking/suricata/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
index 2e17655fc1e8..4b3613690b36 100644
--- a/nixos/modules/services/networking/suricata/default.nix
+++ b/nixos/modules/services/networking/suricata/default.nix
@@ -144,6 +144,9 @@ in
         "2270002"
         "2270003"
         "2270004"
+        "2270005"
+        "2270006"
+        "2270007"
       ];
       description = ''
         List of rules that should be disabled.

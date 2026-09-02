From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] nixos/suricata: add new dnp3 rules to default blacklist
Date: Wed, 02 Sep 2026 23:14:56 +0000
Message-ID: <559318.patch.b3adc699a28e@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/b3adc699a28e9fa786045a8e79e0e7a1cc765a2a
X-GitHub-Login: raducu427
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

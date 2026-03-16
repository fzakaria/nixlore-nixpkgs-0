From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/dependabot.yml: set commit message prefix
Date: Mon, 16 Mar 2026 21:52:55 +0000
Message-ID: <500526.patch.ab188062aca7@nixpkgs.nixlore.dev>
In-Reply-To: <500526@nixpkgs.nixlore.dev>
References: <500526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500526/commits/ab188062aca773fbe7c36aad639204c718a19182
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/dependabot.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/dependabot.yml b/.github/dependabot.yml
index 900be674c46e..4dbbecef0c3b 100644
--- a/.github/dependabot.yml
+++ b/.github/dependabot.yml
@@ -5,3 +5,5 @@ updates:
     schedule:
       interval: "weekly"
     labels: []
+    commit-message:
+      prefix: ".github"

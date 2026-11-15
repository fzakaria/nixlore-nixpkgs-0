From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/README: disallow AI maintainers
Date: Sun, 15 Nov 2026 16:10:58 +0000
Message-ID: <588650.patch.774b39e462b8@nixpkgs.nixlore.dev>
In-Reply-To: <588650@nixpkgs.nixlore.dev>
References: <588650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588650/commits/774b39e462b8b36b3722af83f2e13c6e491d7215
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the recent influx of agents that sometimes even add their
own maintainer handle, we should clarify who is eligible to become a
maintainer.

Co-authored-by: mx+b <nea@nea.moe>
---
 maintainers/README.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/README.md b/maintainers/README.md
index 240879effd6a..09b0c3464ff3 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -24,6 +24,11 @@ In case of critical security updates, the [security team](https://nixos.org/comm
 In case of conflict, the maintainer takes priority and is allowed to revert the changes.
 This can happen for example if the maintainer was on holiday.
 
+> [!NOTE]
+> In accordance with the [Automation/AI policy](../CONTRIBUTING.md#automationai-policy), each contribution needs to have a responsible person in the loop.
+> This policy extends to maintainers especially, requiring all maintainers to be a person capable of taking on responsibility for the packages in nixpkgs they maintain.
+> Therefore, LLM agents are not considered eligible to become maintainers.
+
 ### How to become a maintainer
 
 We encourage people who care about a package to assign themselves as a maintainer.

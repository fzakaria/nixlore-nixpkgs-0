From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] AGENTS: add AGENTS.md and symlink CLAUDE.md
Date: Tue, 23 Jun 2026 16:55:16 +0000
Message-ID: <534657.patch.e358e509f0ae@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657/commits/e358e509f0aeb0317655d8524f1bee60dfa8e501
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add AGENTS.md to direct LLM agents to the Automation/AI policy in CONTRIBUTING.md, and symlink CLAUDE.md to it.

Assisted-by: Antigravity <Gemini 3.5 Flash>
Co-authored-by: Emily <hello@emily.moe>
---
 AGENTS.md | 1 +
 CLAUDE.md | 1 +
 2 files changed, 2 insertions(+)
 create mode 100644 AGENTS.md
 create mode 120000 CLAUDE.md

diff --git a/AGENTS.md b/AGENTS.md
new file mode 100644
index 000000000000..0c349ebbd5b6
--- /dev/null
+++ b/AGENTS.md
@@ -0,0 +1 @@
+Every contribution to Nixpkgs must follow the [automation/AI policy](CONTRIBUTING.md#automationai-policy).
diff --git a/CLAUDE.md b/CLAUDE.md
new file mode 120000
index 000000000000..47dc3e3d863c
--- /dev/null
+++ b/CLAUDE.md
@@ -0,0 +1 @@
+AGENTS.md
\ No newline at end of file

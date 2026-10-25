From: "Ludovic Vanasse" <mail@ludovicvanasse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tracecompass: document 12.1.0 update in release notes
Date: Sun, 25 Oct 2026 17:07:40 +0000
Message-ID: <578901.patch.d41f378fcd78@nixpkgs.nixlore.dev>
In-Reply-To: <578901@nixpkgs.nixlore.dev>
References: <578901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578901/commits/d41f378fcd78940bc237ee4d1073dfe5165209ad
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summarize the CTF2 support and trace indexing fixes included in the
11.2.0 to 12.1.0 update for Nixpkgs 26.11.

Assisted-by: OpenAI Codex (GPT-6)
---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index cd1e79d133fb..b8d1964deabd 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -400,6 +400,8 @@
 
 - `whisparr` is now an alias for `whisparr_2`, and `whisparr_3` is now available.
 
+- `tracecompass` has been updated from 11.2.0 to 12.1.0. This adds support for more CTF2 field types and fixes trace indexing issues. See the upstream [12.0](https://github.com/eclipse-tracecompass/org.eclipse.tracecompass/wiki/NewIn12.0) and [12.1](https://github.com/eclipse-tracecompass/org.eclipse.tracecompass/wiki/NewIn12.1) release notes.
+
 - `homebox` v0.26.0 introduced a new, required value to be set, `HBOX_AUTH_API_KEY_PEPPER`. If one is not provided the module will create one, it is recommended that you back this up as it is part of API Key generation and validation.
 
 - `nextpnr` introduced support for the nexus and gatemate architectures. Building support for each individual architecture can be configured using the package parameters.

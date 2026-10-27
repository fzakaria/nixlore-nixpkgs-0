From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.cocotb: 2.0.1 -> 2.1.0
Date: Tue, 27 Oct 2026 10:21:48 +0000
Message-ID: <579613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579613
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I instructed Claude to update:

> Adds Python 3.14 support, so drop the disabled = pythonAtLeast "3.14" guard. pytest is now a required runtime dependency (not just for tests), and exceptiongroup is needed on Python < 3.11.
> Disable test_ipython_support_interactive: it needs a real interactive IPython/pty session, which doesn't work in the build sandbox.
> Assisted-by: Claude Code (Claude Sonnet 5, claude-sonnet-5)
> Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579613
base-commit: a652b12e0656dcb3b4a2f20910f6ecf45f9fcf9e

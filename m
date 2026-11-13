From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SiYuan 3.7.0 before 3.8.10 Path Traversal File Write via MCP web_fetch
Date: Fri, 13 Nov 2026 10:12:08 +0000
Message-ID: <587342.c6850017908@nixpkgs.nixlore.dev>
In-Reply-To: <587342@nixpkgs.nixlore.dev>
References: <587342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587342#issuecomment-6850017908
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update that covers this is open: #576868 bumps `siyuan` from 3.8.2 to 3.8.10, so it includes the fix for CVE-2026-126776 (siyuan-note/siyuan@94d6a42) as well as the fix for #584438. The PR is waiting for re-review after the 3.8.10 bump; the previous 3.8.9 head built on x86_64-linux and aarch64-linux.

`release-26.05` still carries 3.7.3, so that branch needs its own fix — either a backport of this update or a minimal patch for both CVEs.

Prepared with Codex CLI 0.167.1 (model DeepSeek-V4.1-Flash); reviewed before submission.

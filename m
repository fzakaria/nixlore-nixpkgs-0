From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SiYuan before 3.8.9 Nil Pointer Dereference DoS via MCP resources/read
Date: Fri, 13 Nov 2026 10:12:09 +0000
Message-ID: <584438.c6850018116@nixpkgs.nixlore.dev>
In-Reply-To: <584438@nixpkgs.nixlore.dev>
References: <584438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584438#issuecomment-6850018116
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#576868 has since moved from 3.8.9 to 3.8.10, so it still covers the fix for this issue (3.8.9) and now also covers #587342. It is waiting for re-review after the bump.

`release-26.05` still carries 3.7.3; that branch needs a separate backport or a minimal patch.

Prepared with Codex CLI 0.167.1 (model DeepSeek-V4.1-Flash); reviewed before submission.

From: "NostraDavid" <NostraDavid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_codex_0.139.0_=E2=86=92_0.142.2_/_track_ups?= =?utf-8?q?tream_SSD_write_issue?=
Date: Fri, 26 Jun 2026 19:51:53 +0000
Message-ID: <535553.c4812965733@nixpkgs.nixlore.dev>
In-Reply-To: <535553@nixpkgs.nixlore.dev>
References: <535553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535553#issuecomment-4812965733
X-GitHub-Login: NostraDavid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openai/codex/issues/28224#issuecomment-4805609176

0.142.2 does NOT fix the issue, according to the linked comment.

One temporary solution is this:

> In the meantime, [Linux](https://www.notebookcheck.net/We-tested-Linux-on-the-new-Lenovo-ThinkPad-T16-Gen-5-AMD.1321752.0.html) and [macOS](https://www.notebookcheck.net/Apple-renders-many-apps-unusable-with-update-to-macOS-28.1319611.0.html) users can symlink '~/.codex/logs_2.sqlite' to '/tmp/' to redirect writes to RAM. The file holds no conversation data, so losing it on reboot is fine.

From [notebookcheck.net](https://www.notebookcheck.net/OpenAI-Codex-has-a-critical-bug-that-could-kill-your-SSD-in-under-a-year.1326191.0.html)

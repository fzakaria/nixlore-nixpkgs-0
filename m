From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 19 Oct 2026 19:25:10 +0000
Message-ID: <569770.c6275425933@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6275425933
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick follow-up on the desktop side, since there were some doubts about the service connection earlier: I built `opencode-desktop` on `x86_64-linux` and gave it a run under Xvfb.

- window comes up
- bundled CLI reports `opencode v2.0.32` and `opencode-cli.version` is `2.0.32`
- main log shows `v2 CLI background service ready { version: '2.0.32', port: '49374' }` — no timeout, so dropping the `prod` patch lines up with what the client expects
- only noise in the log is the usual headless GPU/Xvfb stuff, nothing packaging related

cc @MattSturgeon @delafthi

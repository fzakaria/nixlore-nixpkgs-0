From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: install per-agent integration assets into share/herdr/integrations
Date: Mon, 26 Oct 2026 12:29:37 +0000
Message-ID: <567056.r5651932455@nixpkgs.nixlore.dev>
In-Reply-To: <567056@nixpkgs.nixlore.dev>
References: <567056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567056#pullrequestreview-5651932455
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Re-reviewed at 98c9aef (rebased onto 0.9.5). The diff is unchanged. I rebuilt on x86_64-linux: `share/herdr/integrations` still has all 18 agent directories and no `*.test.ts`, and is identical to `src/integration/assets` minus the tests. A store-symlinked claude hook still reports `current (v11)` in `herdr integration status`. The AI disclosure in the commit trailer and the description looks good now. Still LGTM.

Assisted-by: Claude Code (Claude Opus 5.5). Claude ran the rebuild and checks and drafted this comment; I reviewed the results before posting.

Reviewed-by: agilesteel <agilesteel@users.noreply.github.com>

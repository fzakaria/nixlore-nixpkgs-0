From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: add python3 to PATH for agent integration hooks
Date: Wed, 09 Dec 2026 17:28:33 +0000
Message-ID: <599873.c7559962635@nixpkgs.nixlore.dev>
In-Reply-To: <599873@nixpkgs.nixlore.dev>
References: <599873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599873#issuecomment-7559962635
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, thanks for the quick turnaround. I rebuilt the new head on x86_64-linux and ran the Claude hook in a pane with no Python on the host PATH: the pane gets its `agent_session`, so `python3Minimal` works end to end. Closure is 138.8 MiB now.

My approval stands. I don't have commit access, so this needs a committer to merge.

Assisted-by: Claude Code (Claude Fable 5.2)

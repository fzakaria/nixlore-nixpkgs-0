From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: match server revision to the published desktop release
Date: Sat, 14 Nov 2026 12:03:32 +0000
Message-ID: <579073.c6876980951@nixpkgs.nixlore.dev>
In-Reply-To: <579073@nixpkgs.nixlore.dev>
References: <579073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579073#issuecomment-6876980951
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the problem currently present on master? Should the rev of vscode be updated?

No, it actually occurred here: https://github.com/NixOS/nixpkgs/tree/c83a35f1200b806ab5047b29e7933539dd62ebc9/pkgs/applications/editors/vscode — and this PR also originated from that context. I do believe this is worthwhile, however, as there is reason to suspect that similar situations could arise again, it seems that the GitHub tags for VS Code do not necessarily correspond reliably to its actual releases.

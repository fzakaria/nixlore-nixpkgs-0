From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't pass `--version` to `versionCheckHook`
Date: Sun, 24 May 2026 12:37:49 +0000
Message-ID: <522010.c4528662568@nixpkgs.nixlore.dev>
In-Reply-To: <522010@nixpkgs.nixlore.dev>
References: <522010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522010#issuecomment-4528662568
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Also, couldn't all `versionCheckProgramArg = "--help";` be removed too? The hook first tries `--version` and then `--help` automatically.

IMO the practical purpose of explicit `--help` is to not call redundant `--version` so it may be worth keeping it.

From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't pass `--version` to `versionCheckHook`
Date: Sun, 24 May 2026 12:34:57 +0000
Message-ID: <522010.r4352600300@nixpkgs.nixlore.dev>
In-Reply-To: <522010@nixpkgs.nixlore.dev>
References: <522010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522010#pullrequestreview-4352600300
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Also, couldn't all `versionCheckProgramArg = "--help";` be removed too? The hook first tries `--version` and then `--help` automatically.

Reviewed-by: kybe236 <kybe236@users.noreply.github.com>

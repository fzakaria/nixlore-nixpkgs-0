From: "lylythechosenone" <lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update Exodus to latest version
Date: Fri, 09 Jan 2026 14:12:51 +0000
Message-ID: <478411.r3644095214@nixpkgs.nixlore.dev>
In-Reply-To: <478411@nixpkgs.nixlore.dev>
References: <478411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478411#pullrequestreview-3644095214
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Update is fine, but this is not the correct way to merge. Instead of creating a merge commit, rebase your change on `upstream/master` and force push. See `CONTRIBUTING.md`, under "How to's," step 7.

In the future, it's better to start from `upstream/master` than to rebase.

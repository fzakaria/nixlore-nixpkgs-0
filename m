From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: update pnpm.fetchDeps hash
Date: Sat, 19 Jul 2025 10:29:39 +0000
Message-ID: <426407.c3092244552@nixpkgs.nixlore.dev>
In-Reply-To: <426407@nixpkgs.nixlore.dev>
References: <426407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426407#issuecomment-3092244552
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That builds for me and so do these:

Is your /tmp a tmpfs? (do you have `boot.tmp.useTmpfs` enabled?)

> Note that renovate> find: './node_modules': No such file or directory is in both of the log files, can you fix that?

That is expected since the find command deletes the directories.

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchgit.withGitConfig: fix evaluation in cross
Date: Mon, 02 Mar 2026 17:42:17 +0000
Message-ID: <494233.c3985900981@nixpkgs.nixlore.dev>
In-Reply-To: <494233@nixpkgs.nixlore.dev>
References: <494233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494233#issuecomment-3985900981
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that. https://github.com/NixOS/nixpkgs/pull/495684 looks good to me. Reverting ad90665682f3ab433ec633390386700b9a1a1337 would cause CI problems in https://github.com/NixOS/nixpkgs/pull/492100, so I’d rather fix forward here if possible (but of course a revert is fine if we can’t fix it some other way, since it’s my unmerged PR).

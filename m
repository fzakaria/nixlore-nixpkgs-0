From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: langchain-community
Date: Mon, 05 Jan 2026 02:41:27 +0000
Message-ID: <476486.c3708750965@nixpkgs.nixlore.dev>
In-Reply-To: <476486@nixpkgs.nixlore.dev>
References: <476486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476486#issuecomment-3708750965
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. extract-msg is a new problem.
2. I can't get the status of the duckdb fix since nixpk.gs is down.
3. langchain-community was building fine on master when I closed this. 

I'll take a look at extract-msg, but it could take at least a week to land the fix (plus whatever time hydra takes), more if this winds up in staging.

nixpkgs-unstable is especially unstable right now as we're all busy settling python3.14 bugs.

Sometimes the only answer is to wait. Or come join us in filing PRs.

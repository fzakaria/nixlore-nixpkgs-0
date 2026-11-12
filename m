From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: warn about merge commits in pull requests
Date: Thu, 12 Nov 2026 19:42:21 +0000
Message-ID: <585847.c6834069976@nixpkgs.nixlore.dev>
In-Reply-To: <585847@nixpkgs.nixlore.dev>
References: <585847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585847#issuecomment-6834069976
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean to move the code (or at least the import and call of warnAboutMergeCommits). I can't think of any circumstance where we want to merge a merge commit to a development branch from a non-development branch; if that's correct, we should fail the job.

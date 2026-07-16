From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] recyclarr: fix dotnetBuild and dotnetInstall race conditions by building single output
Date: Thu, 16 Jul 2026 18:49:14 +0000
Message-ID: <540119.r4716748054@nixpkgs.nixlore.dev>
In-Reply-To: <540119@nixpkgs.nixlore.dev>
References: <540119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540119#pullrequestreview-4716748054
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Changes all look good to me - but to get the checks to pass so that the PR can be merged, can you remove the empty line (line 44) and force push all of these changes as a single commit, titled something like `recyclarr: fix dotnetBuild and dotnetInstall race conditions`. Right now the PR isn't mergeable due to CI failures. 

I'd also recommend renaming the PR for the sake of clarity. Thanks!

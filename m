From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raxml: fix build with gcc15
Date: Fri, 27 Mar 2026 07:34:16 +0000
Message-ID: <503688.c4140743839@nixpkgs.nixlore.dev>
In-Reply-To: <503688@nixpkgs.nixlore.dev>
References: <503688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503688#issuecomment-4140743839
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's an unrelated failure: `mafft` - [build logs](https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/23621375626/job/68801177201#step:6:989)

Other than that, this PR looks ready.

Will attempt a fix to mafft in a separate PR.

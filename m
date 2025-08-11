From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] etcd_3_5: 3.5.21 -> 3.5.22
Date: Mon, 11 Aug 2025 11:57:13 +0000
Message-ID: <430176.c3174459278@nixpkgs.nixlore.dev>
In-Reply-To: <430176@nixpkgs.nixlore.dev>
References: <430176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176#issuecomment-3174459278
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was referring to your screenshot of the PR job: https://github.com/NixOS/nixpkgs/actions/runs/16697650585/job/47264098664?pr=430176
> 
> This one is green, but that only means that the devshell still works, which only includes treefmt, gh and nixpkgs-review.

Since nixpkgs darwin community builder is building fine. (See nixpkgs-review message above.)
I expect the darwin error to be restricted to the environment that is being used to reproduce that error (nixpkgs-review-gha).

What do we do then?

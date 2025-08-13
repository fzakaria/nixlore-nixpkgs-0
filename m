From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Wed, 13 Aug 2025 13:08:18 +0000
Message-ID: <430436.c3183852889@nixpkgs.nixlore.dev>
In-Reply-To: <430436@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#issuecomment-3183852889
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to make a decision if this PR should go forward or not. And if there are changes to made, lets make it.
There are other PRs will mess with this PR. For example, [Go 1.23 is being dropped](https://github.com/NixOS/nixpkgs/pull/433348). Then, it breaks this PR. If it takes forever this is forever churn. And wont work.

I don~t have a solution for the etcd lifecycle issue yet. I am afraid etcd will be forever delayed in Go version by upstream.

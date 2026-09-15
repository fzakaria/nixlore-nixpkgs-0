From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Tue, 15 Sep 2026 13:24:57 +0000
Message-ID: <546715.c5680926262@nixpkgs.nixlore.dev>
In-Reply-To: <546715@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#issuecomment-5680926262
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming back to this, I have just made [a PR](https://github.com/ygrek/sqlgg/pull/308) on sqlgg to get rid of this dependency in `mybuild`. The PR has been merged mid August, so I think I will just wait for the next release of sqlgg and make a new PR to add it to nixpkgs; that way, we also avoid adding an extra useless package to nixpkgs.

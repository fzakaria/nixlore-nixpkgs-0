From: "d-r-a-b" <d-r-a-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: don't require lib.mkForce to set dbPath
Date: Tue, 19 May 2026 15:59:20 +0000
Message-ID: <517324.c4489609838@nixpkgs.nixlore.dev>
In-Reply-To: <517324@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324#issuecomment-4489609838
X-GitHub-Login: d-r-a-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, sorry this was a lot around a small change. I do think the PR is better for the review, and I learned about `default` and `defaultText`. Thanks for all the help guys!

Confirmed that this builds on my machine, passes the basic `nix repl` test for functionality based on presence of `programs.sqlite`, appears in `man configuration.nix`.

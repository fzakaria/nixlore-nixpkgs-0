From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Sun, 11 Jan 2026 22:11:34 +0000
Message-ID: <437306.c3736071223@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3736071223
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. As long as you don't include `lsprotocol_2023` & `lsprotocol_2025` under one dependencies list, having an explicit `lsprotocol_2025` in a dependency list would not introduce conflicts by itself.

It can create a conflict, e.g. by adding the other version as a dependency of one of the other packages in the dependency list. That's why using a versioned attribute must always happen via overriding the Python package set.
Feel free to search for issues in this repo where a package stopped working, i.e., failed to evaluate, due to exactly this issue.



> 2\. This PR which you claimed is unacceptable does not even violate the rule: There's not a single place in this PR where I add `lsprotocol_2023` or `lsprotocol_2025` to a `dependencies` list.

You're right, I commented on the wrong PR. Sorry!

> What's unacceptable is spending zero effort trying to understand other perspectives in the community and self merging #477297 even after I voiced my concerns. If there is something else that I'm missing, I'd like to know, but it's going to require a bit of effort from you.

I'm sorry but I'm not open to negotiating rules we have set for a good reason. I'm also speaking from experience when I vehemently oppose violations of that rule.

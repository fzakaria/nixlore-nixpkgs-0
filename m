From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Sun, 11 Jan 2026 20:04:59 +0000
Message-ID: <437306.c3735641991@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3735641991
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The second quote describes precisely what is not allowed (and is the rule that this PR violated). Feel free to add a better explanation of why it's not allowed.

@dotlambda What I've been trying communicate is:

1. The rule it lists is too strict for the explanation it gives:
  The docs explain the rule exists because you can't have multiple version in one `PYTHONPATH`.
  What I was trying to get at earlier is the name of the variable that you use in the dependency list is irrelevant. As long as you don't include `lsprotocol_2023` & `lsprotocol_2025` under one dependencies list, having an explicit `lsprotocol_2025` in a dependency list would not introduce conflicts by itself.

2. This PR which you claimed is unacceptable does not even violate the rule: There's not a single place in this PR where I add `lsprotocol_2023` or `lsprotocol_2025` to a `dependencies` list.

What's unacceptable is spending zero effort trying to understand other perspectives in the community and self merging #477297 even after I voiced my concerns. If there is something else that I'm missing, I'd like to know, but it's going to require a bit of effort from you.

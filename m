From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Thu, 05 Feb 2026 20:58:55 +0000
Message-ID: <485285.r3759223541@nixpkgs.nixlore.dev>
In-Reply-To: <485285@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#pullrequestreview-3759223541
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I appreciate the testing section and will try it out later :)
(I'm slightly short on time and don't have `boot.enableContainers = true` set)

This is my first pass review, I've only glanced at the module. Overall it looks good, but I'll read the n8n to understand what is actually needed for task runners.

Can you please split your changes into multiple commits? Each package (or package update) could be separate commits and since the NixOS module diff is quite big, perhaps refactors like the env partitioning can be a new commit. (Extracting the packages to separate PRs would be nice and could result in a quicker merge, but it's not a hard request from me.)

From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Thu, 11 Dec 2025 20:37:49 +0000
Message-ID: <469788.r3567350450@nixpkgs.nixlore.dev>
In-Reply-To: <469788@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#pullrequestreview-3567350450
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I love the idea of merging the tests!

I left some minor comments, but overall this looks very good. I think the last push messed up my comments, so some of them may be out of date.

> I'd also like to help with K3s maintenance going forward

Happy to hear that. The header in `team-list.nix` says you should ping one of the team maintainers, if you want to be added.

```
nix eval -f lib teams.k3s.githubMaintainers --json | jq
```

I suggest you open a PR that adds you to the k3s team in `maintainers/github-teams.json` and ping the team maintainers in the PR.

You may also consider adding yourself as a RKE2 maintainer, if you like to.

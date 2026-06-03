From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace lib.trivial.release with hardcode version
Date: Wed, 03 Jun 2026 23:37:34 +0000
Message-ID: <490979.c4617599587@nixpkgs.nixlore.dev>
In-Reply-To: <490979@nixpkgs.nixlore.dev>
References: <490979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490979#issuecomment-4617599587
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heads up, the COSMIC team got pinged for a non-COSMIC change for the third time

The [comparison](https://github.com/NixOS/nixpkgs/actions/runs/24824733783/artifacts/6597088863) shows a change for `libcosmicAppHook`, which I assume the cosmic team maintains?

```json
# teams.json
{
  "12734494": [
    {
      "attrPath": [
        "libcosmicAppHook"
      ]
    }
  ]
}
```

IIRC, the only reason more people aren't usually pinged on mass-rebuild PRs is because CI caps the reviewers-to-ping count; teams are counted separately, so less likely to hit the cap.

Maybe reach out in our [matrix room](https://matrix.to/#/!EoslJfrUGMtQOAfnht:lassul.us?via=nixos.org&via=matrix.org&via=catgirl.cloud) or open a specific issue to discuss further, I don't want to derail this PR with off-topic discussion 😁

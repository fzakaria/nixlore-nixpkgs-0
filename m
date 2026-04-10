From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 23:29:13 +0000
Message-ID: <508532.c4227318142@nixpkgs.nixlore.dev>
In-Reply-To: <508532@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#issuecomment-4227318142
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Reason why I congested everything into a single commit is because that is what I saw with other packages, where everyone seems to be trying hard to have as few commits introduced to master as possible.

In our `CONTRIBUTING.md` document, we have this guidance on the matter:

```
- Create one commit for each logical unit.
```

The reason behind this guideline is that it allows to surgically revert or backport separate changes in a series, if needed. If everything is squashed into a single blob, it makes it harder.

If other packagers or reviewers approach it differently, it's fair to point them to the guideline and ask to reconsider.

---

Feel free to mark the PR as draft while you are working on it. Once it's split, remove the draft flag so we can consider it for a merge. Thanks.

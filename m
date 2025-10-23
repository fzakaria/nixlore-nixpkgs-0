From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] birdtray: move to `by-name`, refresh
Date: Thu, 23 Oct 2025 14:28:03 +0000
Message-ID: <454840.c3437333553@nixpkgs.nixlore.dev>
In-Reply-To: <454840@nixpkgs.nixlore.dev>
References: <454840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454840#issuecomment-3437333553
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only makes a different if you run with "local eval" with the specific flag. If you don't, the GitHub Eval results will be used, so this will be a no-op when there are no rebuilds on GHA.

Edi: The logs of your nixpkgs-review-gha run also show this:

```
-> Successfully fetched rebuilds: no local evaluation needed
```

This means the GHA results were used.

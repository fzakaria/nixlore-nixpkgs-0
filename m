From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] md-viewer: init at 0.3.22
Date: Sat, 05 Dec 2026 23:16:57 +0000
Message-ID: <580081.c7447453206@nixpkgs.nixlore.dev>
In-Reply-To: <580081@nixpkgs.nixlore.dev>
References: <580081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580081#issuecomment-7447453206
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I actually wrote the prose, but the PR was opened by the agent via github MCP, so I guess it's fair to say it was generated to some extent (I found some m-dashes in the description, even though I never use them personally, for example).
> 
> Should I re-write it manually from scratch? Since there is a new release of md-viewer available and I'd like to bump it for this PR as well, I will be editing it, anyway 🙂

The thing that made me wary was the "Things done" section, which very much read like an LLM had generated some text that tried to serve a similar purpose to the PR template, where a human would just use the template itself.

The rules are more restrictive than I feel is strictly necessary, but I don't think that's a good reason to circumvent them. On that basis, yeah, I think rewriting from scratch is probably sensible. I'd suggest copy-pasting the [PR template](https://raw.githubusercontent.com/NixOS/nixpkgs/refs/heads/master/.github/PULL_REQUEST_TEMPLATE.md) and filling that out yourself.

I'd also suggest reading the other guidelines yourself if you haven't already. I've not tried to do any sort of full review, but I did spot you only have a single commit, but adding yourself as a maintainer should be a separate commit per https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.elm: 0.19.1 -> 0.19.2
Date: Wed, 26 Aug 2026 01:49:12 +0000
Message-ID: <541199.c5419477176@nixpkgs.nixlore.dev>
In-Reply-To: <541199@nixpkgs.nixlore.dev>
References: <541199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541199#issuecomment-5419477176
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, sorry, I think I am too trained to expect All The Checks will always run, like they do at $job that has a lot bigger GH budget.  :(

Anyway, post-hoc `nixpkgs-review` says:

```
--------- Report for 'x86_64-linux' ---------
8 packages failed to build:
elm-land elmPackages.elm-analyse elmPackages.elm-doc-preview elmPackages.elm-graphql elmPackages.elm-verify-examples elmPackages.elm-xref prometheus-alertmanager prometheus-xmpp-alerts

3 packages built:
elmPackages.elm elmPackages.elm-format elmPackages.elm-test
```

I will try to make my way through these in the coming days and weeks.

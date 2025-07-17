From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 20:14:09 +0000
Message-ID: <425831.c3085340350@nixpkgs.nixlore.dev>
In-Reply-To: <425831@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#issuecomment-3085340350
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The open thread on `.github/workflows/created.yml` conserns whether the :+1: prompt footer is wanted at all or not, but does not discuss the fact that the footer is being _moved_ to a CI action.

I'm not convinced moving those lines from the PR template to a CI action is beneficial. The motivating argument for it is to achieve totality (i.e. "all pr must have it"), but I don't think that goal warrants such an expensive approach. It is IMO fine that not all PRs has it. It's a reminder not a rule.

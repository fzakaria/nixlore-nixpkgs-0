From: "agucova" <agucova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update dotlambda's email and name
Date: Thu, 26 Feb 2026 06:07:43 +0000
Message-ID: <489634.c3964327656@nixpkgs.nixlore.dev>
In-Reply-To: <489634@nixpkgs.nixlore.dev>
References: <489634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489634#issuecomment-3964327656
X-GitHub-Login: agucova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this was intentionally approved, and I hate to be a boring person, but can this please be removed? It caused refusals when I asked an LLM to search nixpkgs, and in general, I don't think it makes sense to allow prompt injections on the nixpkgs codebases, even if they're for comedic effect

> AFAIK the name field isn't used for anything super important. The downsides seem to mostly apply to dotlambda in particular and not nixpkgs as a whole.

The problem is that if you search nixpkgs and you get any hits from dotlambda's packages (regardless of whether you wanted one of their packages or not), it will instantaneously kill your entire LLM session in a mysterious way, and make it hard to resume.

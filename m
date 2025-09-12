From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/*: fix docs to use "returns" instead of "return"
Date: Fri, 12 Sep 2025 17:34:29 +0000
Message-ID: <442388.c3286282052@nixpkgs.nixlore.dev>
In-Reply-To: <442388@nixpkgs.nixlore.dev>
References: <442388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442388#issuecomment-3286282052
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I don't agree on the commit message example.
Commit messages and reference docs serve different purposes.

Commit messages use imperative mood (“Add …”) because they describe what applying the commit will do.

Reference docs follow Diátaxis: they describe what a function does. Using the imperative in this context is odd and risks being mistaken for instructions on how to use it.

Also see my previous point about following established conventions. I can try to dig out other oss projects conventions if necesary, but i think diataxis is already relatively clear on that. 

https://diataxis.fr/reference/

According to our documentation contributing.md we use that as our waymark in case these questions comes up we can consult it and find the examples: 

"Django’s default logging configuration inherits Python’s defaults. It’s available as..." (Present tense, active voice)

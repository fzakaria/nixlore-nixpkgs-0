From: "asiantuntija" <asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.47.0 -> 1.49.0
Date: Fri, 11 Sep 2026 00:15:05 +0000
Message-ID: <560858.c5627320909@nixpkgs.nixlore.dev>
In-Reply-To: <560858@nixpkgs.nixlore.dev>
References: <560858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560858#issuecomment-5627320909
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you didn't try building with those tests. `hooks::tests::matcher_filters_by_tool_name` is still failing, it wasn't actually merged because the original PR was closed, and the follow-up only fixed the other race.

I built without that test and it's running fine. `nixpkgs-review` also passes.

Please add the test back, and also add a disclaimer about LLM usage in the commit messages as required by nixpkgs.

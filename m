From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam: add erlang_24 package set for Elixir 1.15 / OTP 24
Date: Fri, 27 Mar 2026 12:06:07 +0000
Message-ID: <504021.c4142135795@nixpkgs.nixlore.dev>
In-Reply-To: <504021@nixpkgs.nixlore.dev>
References: <504021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504021#issuecomment-4142135795
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when OTP 24 reached EOL

Erlang only supports 3 releases at a time, and we follow that. I’m not sure why Req tests against unsupported releases, but a release that hasn’t had security fixes in almost two years will not be added back to nixpkgs.

We also have a pull request template that you or your LLM ignored. Please don’t do that.

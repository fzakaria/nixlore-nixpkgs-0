From: "Tyler-Hardin" <Tyler-Hardin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: 1.11.0 -> 1.13.1
Date: Mon, 10 Nov 2025 18:19:29 +0000
Message-ID: <460299.c3513274343@nixpkgs.nixlore.dev>
In-Reply-To: <460299@nixpkgs.nixlore.dev>
References: <460299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460299#issuecomment-3513274343
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what this does is that it uses github actions to run the tests (same actions as the main repo, ig?). The benefit is that, when you fork that repo and run them yourself, you get to run the tests under your github user, in your own job queue, meaning it gets ran a lot faster than if we wait on the nixpkgs job, which uses the same queue for all PRs.

So nah, because it's all guaranteed to run in a github container, sandbox = whatever is irrelevant, afaik.

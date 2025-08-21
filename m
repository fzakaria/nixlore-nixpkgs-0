From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/github-runner: nodeRuntimes option has no effect
Date: Thu, 21 Aug 2025 00:52:24 +0000
Message-ID: <434830.c3208572031@nixpkgs.nixlore.dev>
In-Reply-To: <434830@nixpkgs.nixlore.dev>
References: <434830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434830#issuecomment-3208572031
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm inclined to create a PR which restores nodeRuntimes to the intended behavior via functionArgs, simply because I don't feel that I have the authority to change the backwards compatibility story.

Yeah, go for it!

> simply because I don't feel that I have the authority to change the backwards compatibility story.

Typically yes, but the runner is useless without the GitHub API and their policy is to deprecate all previous runner versions within 30 days of a new release. The likelihood of someone using a version of this package that _doesn't_ have `nodeRuntimes` support is effectively zero.

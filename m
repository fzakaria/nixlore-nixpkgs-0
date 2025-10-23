From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.2.13 -> 2.2.14
Date: Thu, 23 Oct 2025 21:59:48 +0000
Message-ID: <454793.r3372962226@nixpkgs.nixlore.dev>
In-Reply-To: <454793@nixpkgs.nixlore.dev>
References: <454793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454793#pullrequestreview-3372962226
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You used two different emails for the git author and git committer of your commit, one of which GitHub does not know. This is likely a configuration error with your git, but I figured I should tell you.

You can see this by running `git log --pretty=fuller` instead of `git log` locally. This is why GitHub renders your commit like the committer and author are two different persons.
You can also opt to add and verify your other email to your GitHub account. That won't fix your local git configuration, but it might fix how GitHub is currently rendering it.

Up to you to decide whether you consider this an issue to fix or not.

But if you do end up fixing your local git configuration, consider amending your commit to include the release notes in the commit message too, just like you did in your opening PR comment. That would be great. I forgot to mention it in my first review, sorry. Not blocking.

Either way, thanks!

Reviewed-by: emilylange <emilylange@users.noreply.github.com>

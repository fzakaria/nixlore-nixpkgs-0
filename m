From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy needed for PRs that are seemingly abandoned by their author
Date: Thu, 04 Sep 2025 10:05:51 +0000
Message-ID: <427163.c3252918507@nixpkgs.nixlore.dev>
In-Reply-To: <427163@nixpkgs.nixlore.dev>
References: <427163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427163#issuecomment-3252918507
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nice thing is that we already have a stale bot with most of the functionality needed to automate this decision (it just needs to give a warning that the PR will be marked stale after a further X time of inactivity)

We do *not* have a stale bot that is able to post comments. We are labeling PRs and issues stale via the GitHub actions labeler in https://github.com/NixOS/nixpkgs/blob/master/ci/github-script/labels.js. This does not post comments on purpose. There is no intent to bring back comments for stale PRs.

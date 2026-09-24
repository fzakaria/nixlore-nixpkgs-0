From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Misleading tip from `nixpkgs-ci`: Package maintainers _cannot_ merge PR _without_ involving committers
Date: Thu, 24 Sep 2026 14:26:47 +0000
Message-ID: <566503.c5816063140@nixpkgs.nixlore.dev>
In-Reply-To: <566503@nixpkgs.nixlore.dev>
References: <566503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566503#issuecomment-5816063140
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the merge bot can be confusing, but yes, maintainers cannot merge without `r-ryantm` or intervention from a committer. If the package can be updated using the merge bot, a label will be added to the PR, but only the maintainers of all touched packages can trigger it.

For the linked PR version bump, that unfortunately means waiting for one of two things:

1. The update bot to pick up the new version and open a PR, so the maintainer can merge it directly.
2. A committer to review the PR and merge it. (This option can often take longer than the first, unfortunately. So unless it's a security-critical update or needs manual changes, it's recommended to go with option 1)

I don't entirely agree that the current tip is misleading, but I can definitely see how it could be interpreted that way since it only covers one of the requirements.

Maybe reword it to: "`Maintainers of all touched packages:`" for clarity?

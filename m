From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: remove with lib from meta; hardcoded pname; misc
Date: Thu, 12 Mar 2026 16:42:37 +0000
Message-ID: <499258.c4048257062@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258#issuecomment-4048257062
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: in response to a now-deleted comment...

> This seems like something that is contentious and not super well defined as other PRs that do exactly this have become common place. I've even had others of mine with similar focuses do this that have been merged without issue. Furthermore a quick skim through other linked PRs in that issue show the same sort of pattern of removals in extremely similar ways. I've read the issue and have been involved in previous pushes on the initiative and this all seems to fall in like with with the theme of what others do and then link in that issue to.
>
> I don't think you needed to close this, instead could have just asked for changes and maybe dropping of certain commits to refocus on the other two issues.

as you've said, this is contentious and there's seemingly no "right way" here, which is why i don't think this PR is necessary. i'm not doubting changes like these have been merged before, i simply feel this is down to the personal preference of the developer who wrote the code. PRs like this do not improve code clarity or performance and only serve to nitpick and change things for the sake of suiting someone else's stylistic/syntactic opinions.

i closed the PR because the vast majority of changes here focus on removing `meta = with lib;`, and refocusing on the other two issues would render much of this PR (and those tagged) moot, which is why i think it's better for everyone involved if that discussion be moved somewhere else.

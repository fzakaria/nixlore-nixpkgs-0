From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Sat, 10 Jan 2026 21:20:23 +0000
Message-ID: <478194.r3647207086@nixpkgs.nixlore.dev>
In-Reply-To: <478194@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#pullrequestreview-3647207086
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. 

@Samasaur1 did you want to also add yourself as a maintainer?

---

As per https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#definition-and-role-of-the-maintainer

> For most packages, we expect committers to wait at least a week before merging changes not endorsed by a package maintainer (which may be themselves).

@Frostman are you able to review?

(Ping me if they've not responded after a week)

---

Also, I [tried to run](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/20876995920) a nixpkgs-review, but GHA timed out after 6h. Not surprising given how many packages are affected. I don't see this as a high risk change for any reverse dependencies, given the new drivedb should be similar to the old one and no other inputs were updated.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>

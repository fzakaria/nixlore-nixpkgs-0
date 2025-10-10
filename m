From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons: fix update scripts
Date: Fri, 10 Oct 2025 07:49:34 +0000
Message-ID: <450498.r3321804227@nixpkgs.nixlore.dev>
In-Reply-To: <450498@nixpkgs.nixlore.dev>
References: <450498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450498#pullrequestreview-3321804227
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested updating a few addons and now it works, whereas it previously didn't.

**PS:** these are a few fixes that you can include in this PR:
- updating `reviewer-refocus-card` bumped the version from `0-unstable-2022-12-24` to `0.3.0-unstable-2022-12-24`. They are the same release, but you might want to include the change here so we don't get a PR from r-ryantm for this in the future.
- `pass2fail` also needs `extraArgs = [ "--version=branch" ];`, else it will attempt to update to the tag.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>

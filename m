From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: update-script approach
Date: Sat, 27 Dec 2025 23:04:06 +0000
Message-ID: <468956.c3694282425@nixpkgs.nixlore.dev>
In-Reply-To: <468956@nixpkgs.nixlore.dev>
References: <468956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468956#issuecomment-3694282425
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, `r-ryantm` should make a PR with a title like `discord{,-ptb,-canary,-development}: update various`, and the PR should include commits for each individual variant update

I'm not familiar with `r-ryantm`, but isn't there some way to give it custom settings for packages, for cases like this? If not, this seems more like an issue with `r-ryantm` than with us

If `r-ryantm` can be customized for our needs, I think there are _at least two_ ways we can deal with this:

1. Unspecific titles

- Basically, `r-ryantm` could just always be non-specific with what it updates, e.g., `discord: update various`. This way, at the very least, it's not misleading like https://github.com/NixOS/nixpkgs/pull/468948, where you would assume only `discord-development` got updated when, but instead it was development _and_ canary

2. Prioritise commits

- PR titles are less important than commit ones. Ideally, `r-ryantm` should use a good format for both, but if one has to be incorrect, then the PR one should "take the hit." If `r-ryantm` _cannot_ make a proper PR title _BUT_ can create all individual commit variants, then that would be a good enough middle ground until something better can be done about it

Otherwise:

3. Do nothing

- Well, the script _works_ and Discord does get updated. This is the least ideal option since the git history gets muddied and so do PRs. I would argue Discord is a pretty important package for desktop users, and it is likely someone in the future will go through the commit logs of today; it would be a shame to have such a mess for them

Personally, I can't help much here, but shouldn't we ping someone who is more familiar with `r-ryantm`?

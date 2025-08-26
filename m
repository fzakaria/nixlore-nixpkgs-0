From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop gm6k
Date: Tue, 26 Aug 2025 23:01:44 +0000
Message-ID: <437082.c3225997429@nixpkgs.nixlore.dev>
In-Reply-To: <437082@nixpkgs.nixlore.dev>
References: <437082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3225997429
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your kind expression of interest.

Indeed, you're right that I have become less active on `nixpkgs` lately. I am still highly enthusiastic about the `nixpkgs` technology. However, I think there are some rather bold community issues that lead to demotivation. In late 2023, a member created a destructive PR against some files I'm responsible for, blocked me from responding to the PR, merged it, and tracked down my PRs in order to suggest that they should not be merged. Since then, I tried to mitigate such issues a bit (https://github.com/NixOS/nixpkgs/issues/356607), but so far we have no effective mechanism that would prevent this in case of someone getting into a destructive mood again in the future. Despite this highly demotivating incident, I am very interested in contributing more again, considering that I also found members who have a more constructive idea of interacting, and who value my contributions. As I'd like to continue my work on the more build-intensive packages, I acquired new hardware to help on this. On the other hand, I still think there is more to be done to mitigate destructive interaction patterns.

When it comes to the packages I maintain, I take the raised issues very seriously. Still, I'm a bit surprised by what is presented:

I have been aware of the `minetest-mapserver` PRs, and I looked into them from time to time. They didn't suggest any interaction need, though. They just change the version number and hashes, so they don't interfere with how I had the package in mind or how I feel comfortable with supporting it. Did you expect me to ACK them all?

Regarding `luci-go`, it's a dependency for more chromium-related packages I planned to contribute, but I worked on that effort on an older checkout. I wasn't aware of other packages already using it, so I didn't bother to update it. What surprises me is that no one (not even you, @wolfgangwalther) filed an issue against the package before presuming it's unmaintained. I would understand the criticism if I ignored an issue. Still, I'll have a look now since you seem to need a newer version.

Once, I worked on a PR for several weeks, together with other members, and the registered maintainer didn't provide any reaction at all, nor on subsequent PRs. Still, no one suggested he should be removed. Maybe he would have reacted if we changed the package in ways he didn't intend. Considering that there is no actual practical impact visible from my presumed "non-maintenance", one might think that it implies external reasons (https://github.com/NixOS/nixpkgs/pull/437085) for requesting a drop. I guess this is not the implication you intended.

I request to close this PR.

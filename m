From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maven: add fixed point evaluation to buildMavenPackage
Date: Tue, 28 Apr 2026 19:59:07 +0000
Message-ID: <513696.r4191977542@nixpkgs.nixlore.dev>
In-Reply-To: <513696@nixpkgs.nixlore.dev>
References: <513696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513696#pullrequestreview-4191977542
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code looks good to me, and I think is a good idea to mode towards for builders.

(Note to self: Steal this for my own builder helpers)

I haven't personally built any packages with `buildMavenPackage`, so can merge after someone who has more Maven experience reviews.

Maybe Nitpick: Unsure if it is best practice to include the formatting changes in the main commit, or to separate the just-formatting-changes into a separate commit.

Reviewed-by: Infinidoge <Infinidoge@users.noreply.github.com>

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.gnupg: 1.5.3 -> 1.5.4 and fix build
Date: Thu, 04 Sep 2025 08:49:25 +0000
Message-ID: <437418.c3252559845@nixpkgs.nixlore.dev>
In-Reply-To: <437418@nixpkgs.nixlore.dev>
References: <437418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437418#issuecomment-3252559845
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> btw next time consider fetchpatch if possible... though not a big deal this time as it should be a very temporary patch

I don't think fetchpatch can extract diffs from issue bodies ;-)

(in all seriousness, the link goes to an issue with a diff attached, not a PR, so the approach is fine in this case IMHO)

> Backport failed for release-25.05, because it was unable to cherry-pick the commit(s).

@piotrkwiecinski do you have capacity to resolve conflicts for a backport?

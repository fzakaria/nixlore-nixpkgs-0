From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.11] audiobookshelf: 2.32.0 -> 2.34.0
Date: Wed, 13 May 2026 17:44:41 +0000
Message-ID: <519418.c4443774684@nixpkgs.nixlore.dev>
In-Reply-To: <519418@nixpkgs.nixlore.dev>
References: <519418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519418#issuecomment-4443774684
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think these commits are wrong. Not sure what's going on here, but on master they're

```
𑁱 git log --date=iso --format="%C(auto)%h %C(auto,blue)[%ar]%C(auto)%d %s" --max-count=15 pkgs/by-name/au/audiobookshelf
fe37a5e03965 [2 weeks ago] audiobookshelf: 2.33.2 -> 2.34.0
f1cab92aa2d0 [3 weeks ago] audiobookshelf: 2.33.1 -> 2.33.2
d42b44db3e13 [8 weeks ago] audiobookshelf: 2.33.0 -> 2.33.1
5380291f6a22 [8 weeks ago] audiobookshelf: 2.32.1 -> 2.33.0
eadd95083bb7 [4 months ago] audiobookshelf: use Node.js 22 to resolve build failure
8f370d37b19c [5 months ago] audiobookshelf: 2.32.0 -> 2.32.1
```

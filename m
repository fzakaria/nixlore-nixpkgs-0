From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 2.2.0 -> 2.2.1
Date: Wed, 08 Oct 2025 10:20:26 +0000
Message-ID: <449292.c3380832147@nixpkgs.nixlore.dev>
In-Reply-To: <449292@nixpkgs.nixlore.dev>
References: <449292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449292#issuecomment-3380832147
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it usually takes one week.
So I checked its logs: https://r.ryantm.com/log/reaction/2025-09-28.log
It seems that there are false positives in the search of related opened PRs 😕
This may be because of this line at the end of each PR:
```
Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [pull requests you find important](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc).
```

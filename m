From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbox,rure: use the upstream Cargo.lock
Date: Sun, 06 Dec 2026 03:05:00 +0000
Message-ID: <598173.r6207955779@nixpkgs.nixlore.dev>
In-Reply-To: <598173@nixpkgs.nixlore.dev>
References: <598173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598173#pullrequestreview-6207955779
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Same remarks as on `python3Packages.jiter`:

1. Independent PRs, please
2. Identify whether the original PR needed to override Cargo.lock (which is common when a dependency is too old for us) or if it was missing upstream. If it was missing, when was it added?
3. Is there a version update available?
4. 
If you're doing this in response to a tracking issue, please include its number.

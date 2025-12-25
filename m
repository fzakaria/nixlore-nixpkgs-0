From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Thu, 25 Dec 2025 10:48:58 +0000
Message-ID: <470774.c3691303973@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3691303973
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to squash the review feedback into previous commits.

And:
- I added one more commit that makes sure that the `source/update.py` writes the `source/sources.json` `repositories` entries without `https://` or `https://cache-redirector.jetbrains.com/` prefixes like I manually edited them; almost missed that.
- I updated the IDEs to `2025.3.1` and remove the previous update commit (`d8dc15032231 jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3`) from this PR.

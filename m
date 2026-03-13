From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicost-digikey-api-v4: init 0.1.3
Date: Fri, 13 Mar 2026 17:49:03 +0000
Message-ID: <497933.c4056900991@nixpkgs.nixlore.dev>
In-Reply-To: <497933@nixpkgs.nixlore.dev>
References: <497933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497933#issuecomment-4056900991
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One bit of general feedback: set the title of the PR (and the commit message) to `python3Packages` instead of `python314Packages`. The default of `python3` changes over time: currently it's at 3.13, and it will be 3.14 for release-26.05.

If you have a PR that fixes for one specific Python release, then use the more detailed form.

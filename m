From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-review: 2.13.4 -> 2.13.5
Date: Mon, 27 Apr 2026 21:01:09 +0000
Message-ID: <514145.c4330419398@nixpkgs.nixlore.dev>
In-Reply-To: <514145@nixpkgs.nixlore.dev>
References: <514145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514145#issuecomment-4330419398
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the one gotcha is that the url we put in meta is based on git rev (commit) so even if this gets fixed we will be still linking to the version that correspons with release. But it would be fixed in future versions.

Otherwise this upstream is easy to work with. Elm community is small and we know each other from being around. But I the goal should not be to push them to maintaining it. I will just ask what is a reliable source for the changelong to see what we could agree on.

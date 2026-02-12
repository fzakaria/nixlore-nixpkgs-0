From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchMixDeps, mixRelease: move env variables into env
Date: Thu, 12 Feb 2026 19:13:18 +0000
Message-ID: <489754.c3892896102@nixpkgs.nixlore.dev>
In-Reply-To: <489754@nixpkgs.nixlore.dev>
References: <489754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489754#issuecomment-3892896102
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing a treewide migration of env variables into env and it's easier if the list of variables shrinks rather than having to remember that some are still there but are already fixed in different PRs that I've split off or held back for other reasons. And this builder adds multiple variables to multiple packages. But don't worry, I'll live :)

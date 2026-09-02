From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] fishPlugins.*: modernize
Date: Wed, 02 Sep 2026 16:45:45 +0000
Message-ID: <559194.r5092473189@nixpkgs.nixlore.dev>
In-Reply-To: <559194@nixpkgs.nixlore.dev>
References: <559194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559194#pullrequestreview-5092473189
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nowadays we must also add `__structuredAttrs = true;` to any package we modify. The CI will fail if it doesn't find it.

I noticed you changed some packages to use git tag but others still use git rev.

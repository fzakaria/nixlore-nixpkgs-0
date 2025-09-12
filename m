From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: add options for all secret files
Date: Fri, 12 Sep 2025 06:27:23 +0000
Message-ID: <429983.c3283884161@nixpkgs.nixlore.dev>
In-Reply-To: <429983@nixpkgs.nixlore.dev>
References: <429983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429983#issuecomment-3283884161
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, this is a no from me as-is.

Ah, bummer. I was under the mistaken impression that the goal was for nixos modules to expose secrets as standalone options. I had sent in PRs in the past that were accepted that make this sort of change: https://github.com/NixOS/nixpkgs/pull/388853.

I've since talked to some people, and now understand that this is just a style thing that's up to the module maintainer.

I do still see value in exposing secrets as individual knobs, but this definitely isn't the venue to debate that. Perhaps [vars](https://github.com/NixOS/nixpkgs/pull/370444) (or something like it) will encourage us all to get on the same page someday.

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages_6.chicken: 6.0.0 -> 6.1.0
Date: Sat, 14 Nov 2026 14:33:11 +0000
Message-ID: <587760.c6878890082@nixpkgs.nixlore.dev>
In-Reply-To: <587760@nixpkgs.nixlore.dev>
References: <587760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587760#issuecomment-6878890082
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by "no in-tree users"? The point is that the infra has to do the rebuilds, not that someone actually uses those results.

@vcunat I've been advising master for these egg changes because it's very manageable to nixpkgs-review them, and I don't believe any of them are used in other pkgs in nixpkgs.

Wouldn't the hit on infra be just as bad on staging, but with a greater chance of breaking things?

We can start doing it on staging if you prefer.

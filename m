From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarlett2: 0-unstable-2024-04-06 -> 1.0
Date: Fri, 12 Jun 2026 18:05:34 +0000
Message-ID: <531046.r4487473527@nixpkgs.nixlore.dev>
In-Reply-To: <531046@nixpkgs.nixlore.dev>
References: <531046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531046#pullrequestreview-4487473527
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I dont have a scarlett at hand right now, but the tool seems to work in general

It would probably be good to migrate the package to the `finalAttrs` pattern and, if possible, allow  overriding `firmwareSrc` by moving it out of the let binding.

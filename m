From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages: add tests for elm compiler and related tooling
Date: Wed, 11 Nov 2026 14:15:49 +0000
Message-ID: <586525.c6798198000@nixpkgs.nixlore.dev>
In-Reply-To: <586525@nixpkgs.nixlore.dev>
References: <586525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586525#issuecomment-6798198000
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whether the benefit of being able to test `elm-review` is worth this trade-off ... well, I clearly think it is

I have to disagree. Instead maybe we can use something ready and external. Maybe something more complex like `search.nixos.org` [frontend](https://github.com/NixOS/nixos-search/blob/c73f6f7e7b2367d3e64afff34c561ed67f074e86/frontend/elm.json), and then being able to build it is he final test.

From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: fix build with GCC 15 and C++20
Date: Thu, 08 Jan 2026 11:15:29 +0000
Message-ID: <477756.r3638943010@nixpkgs.nixlore.dev>
In-Reply-To: <477756@nixpkgs.nixlore.dev>
References: <477756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477756#pullrequestreview-3638943010
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I took a different path now; just vendor the necessary patch from the OpenROAD fork.
> I hope this is acceptible.

Yes, I think that's a much better solution.

> ### `x86_64-linux`
> ❌ 2 packages failed to build:
> 
>     * coloquinte
> 
>     * openroad

Openroad is already broken with an open PR to fix it and Coloquinte will potentially work after it's been updated:

- https://github.com/NixOS/nixpkgs/pull/478024
- https://github.com/NixOS/nixpkgs/pull/477801

This PR looks good to me now, but let's wait until these 2 are fixed before we merge.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>

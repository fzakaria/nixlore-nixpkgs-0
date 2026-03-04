From: "bentenjamin" <bentenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: 4.4-0 -> 4.6-0
Date: Wed, 04 Mar 2026 20:17:26 +0000
Message-ID: <496619.c4000027919@nixpkgs.nixlore.dev>
In-Reply-To: <496619@nixpkgs.nixlore.dev>
References: <496619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496619#issuecomment-4000027919
X-GitHub-Login: bentenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a draft PR as I am unsure that my local nixpkgs-review is correct.

> ## `nixpkgs-review` result
> Command: `nixpkgs-review pr 496619` Commit: `ae572364e31c159ce16f7e036bc96fd343528886`
> ### `x86_64-linux`
> ❌ 10 packages failed to build:

My review result above shows 10 packages failing to build, all being dependencies of Lazarus.

Separately from this PR, I tried to review the brand new goverlay update that was just merged, and yet [my nixpkgs-review](https://github.com/NixOS/nixpkgs/pull/496510#issuecomment-3999416308) failed with the same error.

My understanding is that nixpkgs-review should give a relatively host agnostic environment to build/test in, yet for some reason my builds are failing.

If anyone has any ideas for fixing this issue please let me know, I am stumped.

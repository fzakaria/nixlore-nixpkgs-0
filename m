From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 17:05:04 +0000
Message-ID: <514876.c4422974066@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#issuecomment-4422974066
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/Macaulay2/M2/releases/tag/release-1.26.05 !
> 
>     * It looks like the new version does use `jansson`: [Use Jansson for JSON parsing Macaulay2/M2#4133](https://github.com/Macaulay2/M2/pull/4133)
> 
>     * The autotools build parallelizes better now: [Run autotools build in parallel Macaulay2/M2#4153](https://github.com/Macaulay2/M2/pull/4153)

Okay, I updated the version, added `jansson`, and removed the `fetchPatch`.  I left the commit history the way it is so you can add any marginal changes on the latest commit (or one of the ones before it).  Otherwise, I can clean it up.

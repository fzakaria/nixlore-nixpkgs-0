From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sun, 26 Jul 2026 08:14:59 +0000
Message-ID: <535735.c5082679049@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-5082679049
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These are personal attacks

No they're not. You know they're not! Do we need more tequila and loyly for you to accept this? Just stop being Graham...

> ...actual code reviews

Code is not the bottleneck. Code was not the blocker in 2022, it's not the blocker now. "How is this going to interact with the fhs LD so or with future versions of LD so or with dlmopen or with relocatable binaries experiments or with our moving the random strings-hashes out of the headers so we perturb fewer chunks across rebuilds" is the discussion that's missing, not the low level "is this memcmp reading past boundary?" or "what is ≥2?"

> (I've already responded to his previous claims that turned out all to be a bunch of woohoo).

No they didn't, and you'd responded before you let the first review sink in. You're still either missing or ignoring the actual point of that review.

On 26 July 2026 06:49:09 UTC, "Domen Kožar" ***@***.***> wrote:
>domenkozar left a comment (NixOS/nixpkgs#535735)
>
>> I'm far from being able to help with this, but I do wish to add my hope that @domenkozar and collaborators receive @SomeoneSerge's feedback stoicly and respond to the notion of conferring with glibc maintainers.
>
>These are personal attacks, there's nothing to respond to. I'm going to wait for actual code reviews to come and address them hoping for some leadership courage to get this moving.
>

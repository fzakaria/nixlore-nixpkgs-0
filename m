From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmtrust: init at 0.1.0
Date: Sun, 26 Apr 2026 07:24:27 +0000
Message-ID: <510650.c4321523471@nixpkgs.nixlore.dev>
In-Reply-To: <510650@nixpkgs.nixlore.dev>
References: <510650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510650#issuecomment-4321523471
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream package is mature and in stable use -- unless NetworkManager drastically changes, it is essentially complete. I do intend to maintain the nixos port as it is also now in daily, stable use.

Alright, in particular I'm worried about this portion of the packaging guidelines:
> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

This does seem useful though, so I think it's probably OK.

> Noted. As I'm new to maintaining nixpkgs (although not a new maintainer...), I did use Claude to validate my submission so-as to minimize the chances for rejection.

That's a fair use. I'd recommend also looking at existing examples as a double check in any case, whether you use LLMs or not.

You should squash the fixup commit into the others, to reduce noise. Otherwise I approve the package component, need someone with more experience in modules to review that bit before being merged.

From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Sun, 09 Aug 2026 12:55:52 +0000
Message-ID: <550774.c5231629558@nixpkgs.nixlore.dev>
In-Reply-To: <550774@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#issuecomment-5231629558
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxbrunet to link your original comment:
https://github.com/NixOS/nixpkgs/pull/550244#discussion_r3741513158

> This is a good change. I'm not sure why they went with Python 3.11 in the first place? Maybe to ensure as much compatibility with Python that comes prepackaged macOS/Linux? Or maybe to ensure maximal compatibility with anything on Pypi?
With Nix this isn't so much of a concern obviously, as you can make it whatever you wish.

>So I guess the question becomes on of two options:
> 1. We use your solution here. This ensures it correct with what prime-agent may expect but I am worried prone to brittleness, if they change bootstrap.ts.
> 2. Use your idea with nodejs and just pin to python3?

> What do you think?

From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: enable apcu per default
Date: Wed, 07 Jan 2026 17:52:38 +0000
Message-ID: <476386.c3720048796@nixpkgs.nixlore.dev>
In-Reply-To: <476386@nixpkgs.nixlore.dev>
References: <476386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476386#issuecomment-3720048796
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > From my tests, igbinary is also necessary for apcu to be used. (the documentation doesn’t make it obvious, but it’s also part of the debian package it recommend to use).
> 
> https://github.com/search?q=repo%3Awikimedia%2Fmediawiki%20igbinary&type=code
> 
> I don't see where that is being used. 😅

Indeed. I can’t reproduce that result (looking in more detail, I suspect that my server bandwidth might have some issue (I use the Yggdrasil and then a reverse proxy). it doesn’t appear to go more than 30 pages per second, thought the presence of apcu clearly make it go from 100% cpu usage to 50% cpu usage, igbinary or not.

From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfixtools: pcre -> pcre2
Date: Thu, 13 Aug 2026 03:01:31 +0000
Message-ID: <532824.c5275422562@nixpkgs.nixlore.dev>
In-Reply-To: <532824@nixpkgs.nixlore.dev>
References: <532824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532824#issuecomment-5275422562
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at upstream having last made a change a decade ago, why not migrate to postsrsd, if what you want is Sender Rewriting Scheme support?
> 
> Then we could drop this dead package.

Sorry for the delayed response, I was mostly offline for the last 3 weeks.

SRS is indeed what I'm interested in, so I will look into switching my mail server to use `postsrsd` and, if that works, am happy to drop `pfixtools` from nixpkgs.

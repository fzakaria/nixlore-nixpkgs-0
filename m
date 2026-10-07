From: "Mop-u" <Mop-u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quartus-prime-lite
Date: Wed, 07 Oct 2026 11:35:17 +0000
Message-ID: <569588.c6037060992@nixpkgs.nixlore.dev>
In-Reply-To: <569588@nixpkgs.nixlore.dev>
References: <569588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569588#issuecomment-6037060992
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The curlOpts option in fetchurl doesn't respect the `--user-agent` argument in my experience, As a workaround i made a header file with the user agent field inside of it like this:~~

I'll double check to see that this still works and make a PR if it does (It's been about a month since I've needed to redownload quartus)

I'll also have a look at porting over / cleaning up the work I did to get quartus standard and pro working when I have some more free time

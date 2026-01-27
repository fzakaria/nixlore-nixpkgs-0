From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] auto-patchelf: add --structured-logs feature, add test
Date: Tue, 27 Jan 2026 11:28:23 +0000
Message-ID: <483740.c3804628938@nixpkgs.nixlore.dev>
In-Reply-To: <483740@nixpkgs.nixlore.dev>
References: <483740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483740#issuecomment-3804628938
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the PR, it is clean, simple and tested.
> 
> I am not sure how picky I need to be around changes in this hapazard script, but I described two changes that make sense to me to keep code organized and all the features consistent together.
> 
> Please tell me if these make no sense at all, or if you do not have anytime to implement them.

Thanks! The suggestions make sense, and I did apply changes like suggested.

> Also, what is the purpose of that change ? Do you have a motivating example ? I assume the point is some kind of automated tool that would discover missing deps and add them on-demand ?

The motivation is indeed to parse the output coming from auto-patchelf to assist with figuring out what dependencies to add, which could help automated tooling. Having structured logging paves the way for such tooling (and it cleans up the way we do logging).

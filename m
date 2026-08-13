From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Thu, 13 Aug 2026 09:00:43 +0000
Message-ID: <545183.c5278234544@nixpkgs.nixlore.dev>
In-Reply-To: <545183@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#issuecomment-5278234544
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @06kellyjac Good done all your changes, we now treat [Pumpkin-MC/Pumpkin#2554](https://github.com/Pumpkin-MC/Pumpkin/pull/2554) as being merged currently so the test will fail, if it gets merged ill pin a new package version than test, than we could merge
> 
> Sorry I think there's some confusion here, you can't just treat the PR as merged and/or make the change ahead of it landing 😅
> 
> You need to apply it to the package with something along the lines of
> 
> ```
>   patches = [
>     (fetchpatch {
>       # Allow for reading secrets from files
>       # https://github.com/Pumpkin-MC/Pumpkin/pull/2554
>       url = "https://github.com/Pumpkin-MC/Pumpkin/commit/f7d776051494f3e23a75fd22d717b6cc9cd1118b.patch";
>       hash = "sha256-xxxxxdAZNWqBC7ss5nv5mDnJyC3DqxG/Q/FweTrkLnk="; # update me
>     })
>   ];
> ```
> 
> The nixos test should pass when the functionality is added

at that point i dont really know what you want? I treated the Pr as "merged" do to your comment and had in mind when its merged we merge this PR you know? but what patches is i dont know, please be more clear.

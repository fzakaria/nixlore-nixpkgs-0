From: "Confused-Engineer" <Confused-Engineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apps2samsung: init at 2.8.2
Date: Wed, 23 Sep 2026 12:44:10 +0000
Message-ID: <520288.c5795046009@nixpkgs.nixlore.dev>
In-Reply-To: <520288@nixpkgs.nixlore.dev>
References: <520288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520288#issuecomment-5795046009
X-GitHub-Login: Confused-Engineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Strange, when I tested it I used my samsung account to sign the app, I needed FHS otherwise otherwise I got errors at the app signing stage.
> 
> When I installed Litefin I don't think I needed to sign anything or login with my Samsung account at any point. I just launched the app, selected Litefin and the version I wanted and it just worked instantly. Maybe the issue is with the original Jellyfin app? I would recommend not using the original Jellyfin app especially if you are on Jellyfin 12 because I had issues with it always logging me out everytime I turn the TV off and on, and it hasn't been updated in almost a year.
> 
> Could also be because you weren't building the app from source and so some certificates/dependencies for the app might have been missing and it was erroring. Very common with nix packages since everything is sandboxed and declarative.
> 
> Try doing without the FHS first and try whatever you were trying before and see if it works, if it doesn't then we will look into it after :)
> 
> > And haha fair, I will get this updated and use what you gave to help get it cleaned up too. Thank you much, is there a way for me to put your name on it as well, as, credit where credit is due.
> 
> Just add me as one of the maintainers too, the username is the same as my GitHub one.
> 
> 
> One more side note to your code, usually the `meta` goes at the very bottom of the .nix file.

Sounds good, I will try it without again, admittedly I don't really use it much anymore because the Samsung TV is not my primary TV anymore. But I still want to see this app available for everyone haha. This may be a weekend thing for myself.

From: "lilith-roth" <lilith-roth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yrba: init at 2.4.0
Date: Sat, 09 May 2026 09:17:00 +0000
Message-ID: <518130.c4412136344@nixpkgs.nixlore.dev>
In-Reply-To: <518130@nixpkgs.nixlore.dev>
References: <518130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518130#issuecomment-4412136344
X-GitHub-Login: lilith-roth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also, are you sure the project is mature enough to be included in Nixpkgs? only 4 stars and [2 PRs](https://github.com/lilith-roth/yrba/issues?q=sort%3Aupdated-desc+-author%3Alilith-roth+-author%3Aapp%2Fdependabot) from outside
> 
> > Before adding a new package, please consider the following questions:
> > 
> > * Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
> >   ...
> > * How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small...
> 
> [`master`/pkgs/README.md#quick-start-to-adding-a-package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?rgh-link-date=2026-05-08T18%3A37%3A51Z#quick-start-to-adding-a-package)

First of all thank you a lot for this in-depth review, this has been super helpful and I'll definitely integrate your suggestions.

The application is quite far in terms of its functionality and ready for production use, but as you said it has a super small niche, and I would completely agree that the niche is, so far, too small for a major repository like nixpkgs.

With that a question then. Is it possible to have secondary package repositories in nixOS? Similar to having multiple apt or yum/dnf repositories on your system, like installing rpmfusion on Fedora for access to additional packages?
Because I know of two others who would like to set this up on their nixOS servers and me as well, so I wouldn't mind just maintaining a small repository that contains only this application for now.

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.jekyll-webmention_io: 3.3.7 -> 4.1.0
Date: Wed, 24 Sep 2025 09:55:08 +0000
Message-ID: <442661.c3327525464@nixpkgs.nixlore.dev>
In-Reply-To: <442661@nixpkgs.nixlore.dev>
References: <442661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442661#issuecomment-3327525464
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage
> 
> > > this will get downgraded due to
> > > ```
> > > jekyll-webmention_io >= 4.0.0 is incompatible with rails >= 8.0.0.
> > > ```
> > 
> > 
> > Do you want me to revert it?
> 
> Rather than reverting it we should instead split it into two packages, one v3 for Rails users and one v4, like we do for heaps of other packages

`rubyPackages` attribute  is for libraries, ruby is unable to import multiple versions of same gem, for applications use own Gemfile

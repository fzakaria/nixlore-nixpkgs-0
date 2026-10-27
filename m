From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Tue, 27 Oct 2026 19:24:48 +0000
Message-ID: <579247.c6451465422@nixpkgs.nixlore.dev>
In-Reply-To: <579247@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247#issuecomment-6451465422
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We might want to just get it over with and do 'all'.
> 
> Agree, done – fixed up into the first commit.

If we're going to keep the 'all', I think we need all the other dependencies.  It's currently failing to build because it's missing `rapidjson`.

I'm not against saving that for another PR if it's going to turn into a big project.

Also maybe we want to consider doing some of this for 10+ only, since that's where they added `--with-system-libs`?

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: don't gzip deps tarball
Date: Tue, 10 Mar 2026 18:47:56 +0000
Message-ID: <497817.c4033677738@nixpkgs.nixlore.dev>
In-Reply-To: <497817@nixpkgs.nixlore.dev>
References: <497817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497817#issuecomment-4033677738
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm a little concerned that this will cause the size of the deps tarball for envoy to exceed the maximum allowed size on Hydra again, but otherwise LG.
> 
> Can we increase maximum allowed size on hydra? what is it currently?

@picnoir @mweinelt were talking about this today on Matrix (NixOS infrastructure room).

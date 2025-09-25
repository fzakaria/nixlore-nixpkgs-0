From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onetbb: build tbbbind
Date: Thu, 25 Sep 2025 23:22:26 +0000
Message-ID: <446169.c3336220738@nixpkgs.nixlore.dev>
In-Reply-To: <446169@nixpkgs.nixlore.dev>
References: <446169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446169#issuecomment-3336220738
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1 Can you say why you want to enable this?

I suppose it is probably a good idea to have it enabled in general for topology aware scheduling but if there is more to it than that I would be interested to know the details.

The only reservation I'd have about enabling this unconditionally and depending on `hwloc` is whether or not it will work on all of the platforms that `nix` is built for since I don't think all of them are included in the usual CI checks here. I believe it should since `hwloc` is quite portable but can't verify that myself at the moment.

@Ericson2314 @edolstra @Mic92 Any thoughts about this?

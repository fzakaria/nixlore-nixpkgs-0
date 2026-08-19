From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Wed, 19 Aug 2026 19:38:26 +0000
Message-ID: <541149.c5347097189@nixpkgs.nixlore.dev>
In-Reply-To: <541149@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#issuecomment-5347097189
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trueNAHO Regarding [this comment](https://github.com/NixOS/nixpkgs/pull/541149#discussion_r3666927453):

> Should this specifically declare @Sighery as maintainer or should the general Syncthing maintainers
> 
> https://github.com/NixOS/nixpkgs/blob/b540458d8d4e01d014cae11fa43b498fbccfb4b6/pkgs/by-name/sy/syncthing/package.nix#L120-L125
> 
> be duplicated?

I was at a local NixOS meetup here in Vienna last week, and I asked this question to the people there, one of them a Nixpkgs committer. I am paraphrasing, but they stated there is no specific rules, and that many modules do not have any maintainers. Package maintainers may add themselves as module maintainers, but there's also no expectation to do so.

I was told that usually for changes to modules most people will look through the module history, and tag whoever has worked on it before. And regarding automation, there's nothing like r-ryantm for modules, so all changes have to be manually merged by someone with Nixpkgs commit permissions.

Nonetheless it was suggested that if I rely on this module (and I plan to do so for the foreseeable future), to add myself as a maintainer of the module, so I've now done that.

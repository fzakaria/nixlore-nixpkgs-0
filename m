From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: switch fails in emergency mode or nixos-enter chroot
Date: Wed, 21 Jan 2026 02:36:46 +0000
Message-ID: <482080.c3775857633@nixpkgs.nixlore.dev>
In-Reply-To: <482080@nixpkgs.nixlore.dev>
References: <482080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482080#issuecomment-3775857633
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The package search lists @jmbaur as maintainer of switch-to-configuration-ng.
> > 
> > But it might be a UX issue of nixos-rebuild when the behavior is expected.
> 
> Maybe, but those messages come directly from `switch-to-configuration`. Adding logic to `nixos-rebuild` to try to parse those errors and give better feedback to the user seems... less than ideal to say the least.
> 
> It also means if `switch-to-configuration` changes for some reason we will also need to propagate the same changes to `nixos-rebuild`.
> 
Agreed, I'm actually not sure how nixos-rebuild could have worked within the chroot without the output path already having been built or if the daemon socket is forwarded into the chroot via bind mount or some other mechanism.

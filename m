From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] cachix: 1.7.9 -> 1.9.1
Date: Sat, 13 Dec 2025 23:52:06 +0000
Message-ID: <454831.c3649939245@nixpkgs.nixlore.dev>
In-Reply-To: <454831@nixpkgs.nixlore.dev>
References: <454831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454831#issuecomment-3649939245
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So, you are suggesting what exactly for backports then?
> 
> Security fixes, serious bugfixes.
> 
> If a project is, themselves, signifying that a change isn't the most minor change they can make through the version number, that is often the first clue.

Unfortunately this interpretation does not align with our contribution guidelines, see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases. The contribution guidelines specifically allow minor updates - they even allow *major* version updates for some packages, which depend on, for example, a hosted service. I'd argue that cachix is that, because eventually the CLI will have to work with whatever cachix is running in production.

If you think these guidelines should be changed, feel free to open a PR to them - but please don't yell at me when I'm doing a perfectly fine backport according to the contribution guidelines. It *seems*, although there is not much detail yet, that there is something that you could report upstream for cachix, if you're unhappy with how it changed its behavior. It doesn't seem like here is the right place, though. Thank you.

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Fri, 15 May 2026 21:27:11 +0000
Message-ID: <428084.c4463777848@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4463777848
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant 

> The modular service can't become load-bearing before we even have a proper design.

What is becoming load bearing? No one is ripping out the non-modular services infrastructure, are they?

> Which makes no sense because the only init system fleshed out in this repo is systemd.

That is just one motivation for modular services. Another, more basic one, is having more than one instance for a service. Right now, for example, you get *one* postgresql and must use separate logical DBs within it. Even if we never support anything but systemd, there are still a bunch of reasons why we would like to lift this annoying restriction and allow as many or few postgresql services to be run as one wants. It's not the 1990s anymore --- everyone knows that Singletons are Bad.

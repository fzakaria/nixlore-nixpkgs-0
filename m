From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation/Feature: Preferred install option for packages
Date: Thu, 16 Jul 2026 03:45:36 +0000
Message-ID: <540501.c4987938169@nixpkgs.nixlore.dev>
In-Reply-To: <540501@nixpkgs.nixlore.dev>
References: <540501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540501#issuecomment-4987938169
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I'm saying "install" because that's what https://search.nixos.org says. I can only speak for my specific case, this is a very broad topic, but "preferred" indeed is only a suggestion. I'm sure someone with enough will can do an unnatural thing and make use of it another way than what I intended. I'm talking about "option" because this repo is strictly NixOS specific. Home Manager or else are out of scope, even though, having metadata for them, especially since the search engine has started showing HM options, would be interesting.
2. Yes, the attribute should be assigned per package, not per module.
3. I'm not qualified enough in the NixOS hierarchy to have a strong opinion on this, but an arbitrary string seems the most reasonable option, given that it only needs a check at PR time, and is metadata anyways.

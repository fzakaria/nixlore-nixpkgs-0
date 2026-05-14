From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Thu, 14 May 2026 18:33:30 +0000
Message-ID: <428084.c4453609921@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4453609921
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes we need to design things properly and can't just rush everything or else we'll end up pulling another Flake

This is kinda, [what I feared might happen](https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2254621123).

And I must say, e.g. this `_class = ""` stuff in [nixos search](https://search.nixos.org/options?channel=25.11&query=services#show=option%253Aservices.SystemdJournal2Gelf.enable) that has no meaning except in the context of modular services gives me "it's 2020 and half-baked flakes are being added everywhere"-vibes.

Same for whatever `<imports = [ pkgs.ghostunnel.services.default ]>.ghostunnel.allowAll` is supposed to be which greets me whenever I open `configuration.nix(8)`.

Now, it didn't took much time to find the first review asking for something to be a modular service instead (https://github.com/NixOS/nixpkgs/pull/509610#pullrequestreview-4158230819) and things being a modular service only (https://github.com/NixOS/nixpkgs/pull/508462).

So to me it actually looks like history is repeating itself here.

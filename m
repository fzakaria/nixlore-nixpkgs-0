From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Thu, 25 Sep 2025 04:36:59 +0000
Message-ID: <445342.c3332109275@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3332109275
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SebastianStork , jumping in the conversation :)

From what I recall, when I created the module, I put this default value because I deployed a distributed architecture. As the module was initially made only for me and my company, I did not thought about changing the default value for this option. I think this is why we ended up with these default values !

This module was my first module ever anyway and a lot has changed since then, but I wanted to clarify on why some values might seem strange at first glance !

Cheers,

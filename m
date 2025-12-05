From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add options to configure stage 1 and stage 2 boot greetings
Date: Fri, 05 Dec 2025 19:22:17 +0000
Message-ID: <464685.r3546114253@nixpkgs.nixlore.dev>
In-Reply-To: <464685@nixpkgs.nixlore.dev>
References: <464685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464685#pullrequestreview-3546114253
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into the `lustrateMessage` thing a bit more:

https://github.com/NixOS/nixpkgs/blob/6e6f74eccc8d276043cb37eca1581a0c6d4ea16b/nixos/doc/manual/installation/installing-from-other-distro.section.md?plain=1#L219-L222

I'm pretty sure that message occurs only when "lustrating" is specifically requested by the user, so I feel like making it configurable would only be clutter. Feel free to disagree and I'll give this an approval anyways, but I don't think it's worth including.

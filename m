From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryujinx: remove; ryubing: remove
Date: Fri, 18 Jul 2025 19:41:52 +0000
Message-ID: <425950.c3090537055@nixpkgs.nixlore.dev>
In-Reply-To: <425950@nixpkgs.nixlore.dev>
References: <425950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425950#issuecomment-3090537055
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Responding to @artemist

> Has nixpkgs received any request yet, either from Nintendo or a foundation lawyer?
> ...
> I do not see a purpose in complying in advance.

Not to my knowledge, no, but this line of reasoning leads to the territory of playing aloof until the legal hammer is brought upon us, I'd like corporate firms not to bring down the hammer on nixpkgs if we can avoid it nor promote the mindset of waiting for things to blow up on us before taking action when we already see red flags in front of us.

> nixpkgs includes other packages that some would argue could be used to violate the DMCA and have for years.

I don't find this a compelling argument: the idea that other packages can be considered problematic is something that shouldn't have an effect on whether or not it is okay to keep Ryujinx/Ryubing on nixpkgs. Also, please cite specific cases instead of being vague, and if you think those packages should also be removed, then a PR should be made for them as well as a separate matter.

I can use this same argument in favor of removing Ryujinx as there are other packages that have been removed for similar takedown-related reasons, just like with Yuzu as linked beforehand.

***

For what it's worth: this is where decentralized package management is more key than ever and Nix helps enable it via flakes/version pinning. Ryubing can host a `flake.nix` on their own Git forge and Ryubing Nix users would add it as part of their flake inputs (repeat for any non-flake/compatible mechanism). If this isn't an option, then in my own opinion, what was even the point of developing it in the first place if we'll have nixpkgs host unmaintained archival software that's in legal crosshairs (referring to Ryujinx specifically) until we hear a knock on our door?

Are flakes and co. only meant for `-git` software or dev environments or can it actually be a way for application developers to ship their software without having to be hosted on nixpkgs?

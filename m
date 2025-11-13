From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Thu, 13 Nov 2025 00:14:05 +0000
Message-ID: <459651.c3524457310@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3524457310
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That seems like a more general `overrideAttrs` issue; can I suggest opening a separate issue for `overrideAttrs` argument validation?

I could imagine some form of validation against `finalAttrs`, but that would be *very* strict and coupled to the `makeDerivationExtensible` part of `stdenv.mkDerivation` implementation.

BTW, that is one of the motivation for people to explore module-based packaging. (See @DavHau's [drv-parts](https://github.com/DavHau/drv-parts) and [dream2nix](https://github.com/nix-community/dream2nix) for detail.)

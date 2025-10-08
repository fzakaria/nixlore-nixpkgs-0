From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ctranslate2: Fails to build on nixos-unstable due to CMake version incompatibility
Date: Wed, 08 Oct 2025 04:31:50 +0000
Message-ID: <449671.c3379530484@nixpkgs.nixlore.dev>
In-Reply-To: <449671@nixpkgs.nixlore.dev>
References: <449671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449671#issuecomment-3379530484
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have been addressed here https://github.com/NixOS/nixpkgs/pull/449460. It will probably take a few days to propagate to `nixos-unstable`. As far as temporary workarounds, you can consider dropping to the stable version of broken packages. Let me know if you need help with that.

FYI, in the future, you should tag the **package's specific maintainers**, not the entire nixos maintainer list. I don't think that tagging the full maintainer list as you did actually does anything. You can find the maintainers at [search.nixos.org](https://search.nixos.org/packages?channel=unstable&show=ctranslate2&query=ctranslate2). There you will see a list of the package maintainers' GitHub handles.

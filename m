From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Mon, 15 Sep 2025 12:43:54 +0000
Message-ID: <443122.r3224363544@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#pullrequestreview-3224363544
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like the direction this build helper is going.

Two extremely small changes requested for the build helper, then some more vaguely "more" requests.

cc @NixOS/linux-kernel 

I do think there are a couple missing pieces if this is to become a common way of expressing Linux kernel modules.

1. Documentation as a build helper in the Nixpkgs manual. Caveats about use in `by-name` would go here.

2. Documentation about how to _use_ these derivations in the NixOS manual. The first conversion is `rtl8821cu` which is part of kernel packages. Is this build helper suitable for `pkgs/by-name`? If a derivation were packaged there, how would someone use it? Is there a passthru or meta attribute for the name that ought to go in `boot.kernelModules`? Is that always going to be `pname`? How about what's in `boot.extraModulePackages`?

Thanks again for your work @JohnRTitor.

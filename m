From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goofcord: 1.7.1 -> 2.2.0
Date: Mon, 09 Feb 2026 16:48:24 +0000
Message-ID: <487177.c3872832883@nixpkgs.nixlore.dev>
In-Reply-To: <487177@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177#issuecomment-3872832883
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So far, this has somehow taken my entire day. But I got it working by building both Venbind and Venmic on Nix and ditching the prebuilt binary completely. That said, this approach comes with a significant downside due to the multilayered dependencies we have to vendor and manage, as you can see in the `venmic-addon.nix` file, along with some fragile patching that could break if upstream changes their `CMakeLists.txt`. This also means that future update attempts will be more difficult to carry out.
> 
> I’d like to know your opinion on this implementation so I can adjust as needed.

Seems fine to me, will other packages be able to use venbind and venmic as well, just to be discord client agnostic. Also anything that the developer of Goofcord that can make your life easier with maintaining this?

From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plugin-playground: init at 1.0-pre
Date: Wed, 24 Jun 2026 01:39:16 +0000
Message-ID: <534452.rc3464030004@nixpkgs.nixlore.dev>
In-Reply-To: <534452.rc3462351153@nixpkgs.nixlore.dev>
References: <534452@nixpkgs.nixlore.dev> <534452.rc3462351153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534452#discussion_r3464030004
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plugin-playground/package.nix b/pkgs/by-name/pl/plugin-playground/package.nix

Sure! It already works, and I think many tweak developers will be excited about an Ammonia successor  that supports Nix-based development. We've been using Nix flakes recently for tweak development, and the original Ammonia Injector was not compatible with Nix until I created a PAC stripping tool. Plugin Playground has since implemented a similar solution.

The pre label simply indicates that this successor to the Ammonia Injector is still under development. This is more for our tweak users and those wanting to try out Plugin Playground instead of using Ammonia for installing plugins, as PAC Stripping and our GUI Configurator for Plugin Playground are new features, as well as the underlying backend implementation of .dylib injection.

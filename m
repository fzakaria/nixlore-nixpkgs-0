From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.60.0 -> 0.60.3
Date: Fri, 20 Feb 2026 16:07:48 +0000
Message-ID: <488091.c3935781308@nixpkgs.nixlore.dev>
In-Reply-To: <488091@nixpkgs.nixlore.dev>
References: <488091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488091#issuecomment-3935781308
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coyotoid I think we'd only backport it if there were security issues.

> stable is still on 0.59.0 which fails to build

Are you saying that 0.59.0 is broken in stable or that's just the last version that works in stable?

You could use a combination of [disabledModules](https://nixos.wiki/wiki/NixOS_modules#disabledModules_attribute) and `import` to pull in just the module and package from unstable if you want the updated version. [Example](https://frodux.dev/Frodux/nixos/src/branch/main/modules/navidrome.nix#L14-L19)

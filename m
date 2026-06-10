From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Wed, 10 Jun 2026 20:27:12 +0000
Message-ID: <530025.c4674156897@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#issuecomment-4674156897
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you test whether these plugin versions are compatible with NetBox 4.6?
Some plugins have newer releases, we may need to upgrade certain plugins for netbox_4_6.
Also, please squash the second commit into the first; CI is failing, so keeping them separate doesn't make sense.
> Attribute `pkgs.netbox_4_6` is a new package with `__structuredAttrs` unset or set to `false`.
>  Please enable `__structuredAttrs = true;` in pkgs/by-name/ne/netbox_4_6/package.nix. (NPV-166)

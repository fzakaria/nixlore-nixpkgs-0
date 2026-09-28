From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bequiet-udev-rules: init at 0-unstable-2026-02-19; nixos/hardware: init bequiet (udev rules for bequiet peripherals [mice and keyboards])
Date: Mon, 28 Sep 2026 13:15:43 +0000
Message-ID: <492195.rc4122565495@nixpkgs.nixlore.dev>
In-Reply-To: <492195.patch.7f6242e2412c@nixpkgs.nixlore.dev>
References: <492195@nixpkgs.nixlore.dev> <492195.patch.7f6242e2412c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492195#discussion_r4122565495
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bequiet-udev-rules/package.nix b/pkgs/by-name/be/bequiet-udev-rules/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "udev rules that give logged in users permissions to administer bequiet peripherals";
> +    platforms = lib.platforms.linux;
> +    # We think they are so simple that they are uncopyrightable
> +    license = lib.licenses.publicDomain;
> +    maintainers = with lib.maintainers; [
> +      niels
> +    ];
> +  };

Per https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes the `meta` attributes should be the placed last in the definition.

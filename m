From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bequiet-udev-rules: init at 0-unstable-2026-02-19; nixos/hardware: init bequiet (udev rules for bequiet peripherals [mice and keyboards])
Date: Mon, 28 Sep 2026 13:12:19 +0000
Message-ID: <492195.rc4122533820@nixpkgs.nixlore.dev>
In-Reply-To: <492195.patch.7f6242e2412c@nixpkgs.nixlore.dev>
References: <492195@nixpkgs.nixlore.dev> <492195.patch.7f6242e2412c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492195#discussion_r4122533820
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bequiet-udev-rules/package.nix b/pkgs/by-name/be/bequiet-udev-rules/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -Dpm644 $src $out/lib/udev/rules.d/70-bequiet.rules
> +  '';
> +
> +  meta = {
> +    homepage = "https://iocenter.bequiet.com";
> +    description = "udev rules that give logged in users permissions to administer bequiet peripherals";
> +    platforms = lib.platforms.linux;
> +    # We think they are so simple that they are uncopyrightable

I'm aware this is a copy-paste from `wooting-udev-rules`, but I'm wary of the "we" here. I certainly wouldn't be comfortable being included in this assertion (partly because I'm based in the UK, and the UK has a much lower threshold of originality and much stronger "sweat of the brow" protections than (say) the USA).

This means I wouldn't be comfortable merging this PR, but I don't think that prevents anyone else doing so.

If we can link to some evidence that the author considers this public domain, I'd be much happier.

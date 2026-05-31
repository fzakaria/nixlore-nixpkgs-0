From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.5 -> 10.0.0, nixos/kmscon: RFC42 treatment
Date: Sun, 31 May 2026 09:52:39 +0000
Message-ID: <520693.rc3330019722@nixpkgs.nixlore.dev>
In-Reply-To: <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
References: <520693@nixpkgs.nixlore.dev> <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520693#discussion_r3330019722
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -55,6 +61,22 @@ in
> [...]
> +
> +      Add your font to `fonts.packages` and configure it with
> +      `services.kmscon.config.font-name` instead.
> +    '')
> +    (lib.mkRemovedOptionModule [ "services" "kmscon" "extraConfig" ] ''
> +      `services.kmscon.extraConfig` is removed.
> +
> +      Add your extra configuration options to `services.kmscon.extraOptions` instead.

I think this should say something like "add your config to the new `services.kmscon.config` option instead"

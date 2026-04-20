From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Mon, 20 Apr 2026 20:45:51 +0000
Message-ID: <509595.rc3113567518@nixpkgs.nixlore.dev>
In-Reply-To: <509595.rc3112818952@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.rc3112818952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3113567518
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -39,16 +41,118 @@ in
> [...]
> +          default = { };
> +          apply = lib.mapAttrs (_: v: v.value);
> +          description = ''
> +            Flags to pass to the service process.
> +            The key is the flag name (e.g. `"--port"`), the value is the flag value.
> +
> +            - `true`: flag is passed without a value (e.g. `--verbose`)
> +            - `false`: flag is omitted

ah right, the documentation is still from an earlier implementation, will fix it tomorrow

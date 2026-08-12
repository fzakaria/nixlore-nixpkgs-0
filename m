From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: various group membership fixes
Date: Wed, 12 Aug 2026 15:00:55 +0000
Message-ID: <550923.rc3767603753@nixpkgs.nixlore.dev>
In-Reply-To: <550923.rc3766969501@nixpkgs.nixlore.dev>
References: <550923@nixpkgs.nixlore.dev> <550923.rc3766969501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550923#discussion_r3767603753
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -270,7 +270,27 @@ in
> [...]
> -      description = "User under which Paperless runs.";
> +      description = ''
> +        User under which Paperless runs
> +
> +        ::: {.note}
> +        If left as the default value this user will automatically be
> +        created on system activation, otherwise you are responsible for
> +        ensuring the group exists before the paperless service starts.

Weirdly enough, this actually still renders correctly in the nixos manual. I'm not entirely sure why. See the redis instance user/group options in the manual for an example.

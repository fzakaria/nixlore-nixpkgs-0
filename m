From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] entire: init at 0.4.4
Date: Mon, 16 Feb 2026 09:40:00 +0000
Message-ID: <490977.rc2811501227@nixpkgs.nixlore.dev>
In-Reply-To: <490977.rc2811399141@nixpkgs.nixlore.dev>
References: <490977@nixpkgs.nixlore.dev> <490977.rc2811399141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490977#discussion_r2811501227
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entire-cli/package.nix b/pkgs/by-name/en/entire-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "entire-cli";
> +  version = "0.4.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "entireio";
> +    repo = "cli";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Vg0ktRsLooLBqixTyWtAwOnt7lO6RMNcnrOAwtE6U78=";

@returntoreality, thanks! I will fix them.

```console
$ nix-prefetch-github entireio cli --rev v0.4.4
{
    "owner": "entireio",
    "repo": "cli",
    "rev": "2f0ad9abc811e6e137f86ef0520008910151a35b",
    "hash": "sha256-6/TsSmJ0z72Ta5ZihO06uV4Mik+fFpm8eCa7d5zlq24="
}
```

Fixed with [238b522](https://github.com/NixOS/nixpkgs/pull/490977/commits/238b522e1eb2601b45c471a171134b070e451562).

From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlf: 1.4.1 -> 1.4.1-unstable-2026-03-27
Date: Sat, 02 May 2026 14:12:58 +0000
Message-ID: <512561.rc3176740028@nixpkgs.nixlore.dev>
In-Reply-To: <512561.patch.7362e80be8bd@nixpkgs.nixlore.dev>
References: <512561@nixpkgs.nixlore.dev> <512561.patch.7362e80be8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512561#discussion_r3176740028
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlf/package.nix b/pkgs/by-name/tl/tlf/package.nix
> @@ -9,53 +9,58 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "tlf";
> +    owner = "Tlf";
>      repo = "tlf";
> -    rev = "tlf-${finalAttrs.version}";
> -    sha256 = "1xpgs4k27pjd9mianfknknp6mf34365bcp96wrv5xh4dhph573rj";
> +    rev = "e6385f88ad793043d874b89d56d29bea5dac4e26";
> +    sha256 = "sha256-XYj0vUqxnc6SuH+fV0EWgVBV3W1W2yhMCK/zcEWrMQ4=";

```suggestion
    hash = "...";
```
possible to use `hash` here?

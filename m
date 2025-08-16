From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual: doc/build-helpers: fix broken links to derivation's advanced attributes
Date: Sat, 16 Aug 2025 12:00:29 +0000
Message-ID: <427734.rc2280395125@nixpkgs.nixlore.dev>
In-Reply-To: <427734.patch.618155ad6704@nixpkgs.nixlore.dev>
References: <427734@nixpkgs.nixlore.dev> <427734.patch.618155ad6704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427734#discussion_r2280395125
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -57,8 +57,8 @@ runCommandWith :: {
>      You have to create a file or directory `$out` for Nix to be able to run the builder successfully.
>      :::
>  
> -[allowSubstitutes]: https://nixos.org/nix/manual/#adv-attr-allowSubstitutes
> -[preferLocalBuild]: https://nixos.org/nix/manual/#adv-attr-preferLocalBuild
> +[allowSubstitutes]: https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-allowSubstitutes
> +[preferLocalBuild]: https://nix.dev/manual/nix/2.30/language/advanced-attributes.html#adv-attr-preferLocalBuild

```suggestion
[preferLocalBuild]: https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-preferLocalBuild
```

I guess we'd want to link to the same version in all links?

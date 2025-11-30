From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomat: enable completion and install man pages
Date: Sun, 30 Nov 2025 01:16:54 +0000
Message-ID: <466400.rc2573283049@nixpkgs.nixlore.dev>
In-Reply-To: <466400.patch.911b841b1d85@nixpkgs.nixlore.dev>
References: <466400@nixpkgs.nixlore.dev> <466400.patch.911b841b1d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466400#discussion_r2573283049
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomat/package.nix b/pkgs/by-name/to/tomat/package.nix
> @@ -34,6 +36,31 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      target/man/tomat-resume.1 \
> +      target/man/tomat-skip.1 \
> +      target/man/tomat-start.1 \
> +      target/man/tomat-status.1 \
> +      target/man/tomat-stop.1 \
> +      target/man/tomat-toggle.1 \
> +      target/man/tomat-watch.1 \
> +      target/man/tomat.1

```suggestion
    installManPage target/man/*
```

To avoid missing any new manpages?

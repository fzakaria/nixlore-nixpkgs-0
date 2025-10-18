From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grayjay: 10 -> 12
Date: Sat, 18 Oct 2025 16:25:22 +0000
Message-ID: <453129.rc2442485362@nixpkgs.nixlore.dev>
In-Reply-To: <453129.patch.20d6c5513a31@nixpkgs.nixlore.dev>
References: <453129@nixpkgs.nixlore.dev> <453129.patch.20d6c5513a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453129#discussion_r2442485362
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -35,15 +35,14 @@
> [...]
>      domain = "gitlab.futo.org";
>      owner = "videostreaming";
>      repo = "Grayjay.Desktop";
>      tag = version;
> -    hash = "sha256-ap0NnjyBjvyFjHPu9vACQMoOXqwz90/8QqSfPFqfh5U=";
> +    hash = "sha256-UIH67Ky2IJVF45kK6tHFT5nPMfytDsgAfece0Tv8cIE=";
>      fetchSubmodules = true;
> -    fetchLFS = true;

LFS is required because it brings in `dotcefnative`. Unfortunately, I can't leave a suggestion but I was able to build and run using this:
```
hash = "sha256-YJlUxoeGodPwPabLN+g0YOJ7dTZgFxJqyQGu5SYk0J8=";
fetchSubmodules = true;
fetchLFS = true;
```

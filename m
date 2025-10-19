From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grayjay: 10 -> 12
Date: Sun, 19 Oct 2025 00:20:16 +0000
Message-ID: <453129.rc2442695501@nixpkgs.nixlore.dev>
In-Reply-To: <453129.rc2442485362@nixpkgs.nixlore.dev>
References: <453129@nixpkgs.nixlore.dev> <453129.rc2442485362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453129#discussion_r2442695501
X-GitHub-Login: Kruziikrel13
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

For some reason when I try and build with this on my local machine, or even by applying the updates as an overlay it fails to build and hangs on 
```
[1/0/3 built] building source: sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
```

If it's working on your end, will just submit it for review now and see if the bot can build it properly.

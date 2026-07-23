From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: mark as being removed in 26.11
Date: Thu, 23 Jul 2026 22:16:49 +0000
Message-ID: <545055.rc3641723833@nixpkgs.nixlore.dev>
In-Reply-To: <545055.patch.7cb9f881c427@nixpkgs.nixlore.dev>
References: <545055@nixpkgs.nixlore.dev> <545055.patch.7cb9f881c427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545055#discussion_r3641723833
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
> @@ -175,5 +175,6 @@ stdenv.mkDerivation (finalAttrs: {
>        "gdk-x11-2.0"
>        "gtk+-x11-2.0"
>      ];
> +    problems.removal.message = "gtk2 is deprecated and will be removed from Nixpkgs 26.11 because its final release 2.24.33 happened in December 2020.";

```suggestion
    problems.removal.message = "gtk2 is deprecated and will be removed from Nixpkgs 26.11 because its final release 2.24.33 happened in December 2020. See https://github.com/NixOS/nixpkgs/issues/410814.";
```

Do we want the tracking link in there?

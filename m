From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manga-cli: unstable-2022-04-11 -> unstable-2022-02-08
Date: Tue, 26 May 2026 08:43:21 +0000
Message-ID: <472789.rc3302442449@nixpkgs.nixlore.dev>
In-Reply-To: <472789.patch.06286a98e4c3@nixpkgs.nixlore.dev>
References: <472789@nixpkgs.nixlore.dev> <472789.patch.06286a98e4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472789#discussion_r3302442449
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manga-cli/package.nix b/pkgs/by-name/ma/manga-cli/package.nix
> @@ -9,13 +9,13 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "7USTIN";
> +    owner = "stl3";
>      repo = "manga-cli";
> -    rev = "a69fe935341eaf96618a6b2064d4dcb36c8690b5";
> -    sha256 = "sha256-AnpOEgOBt2a9jtPNvfBnETGtc5Q1WBmSRFDvQB7uBE4=";
> +    rev = "75c061f4a3b4fd76c289348fb04a4b4894eb251c";
> +    sha256 = "sha256-o3C84w9MhE16YHzbFzzlozhirqNS2RhBHRCRyWoxU3w=";

small nitpick, but would be fine without this change.

```suggestion
    hash = "sha256-o3C84w9MhE16YHzbFzzlozhirqNS2RhBHRCRyWoxU3w=";
```

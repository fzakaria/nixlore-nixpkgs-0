From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update highs to 1.12.0
Date: Mon, 27 Oct 2025 12:04:54 +0000
Message-ID: <456159.rc2465404398@nixpkgs.nixlore.dev>
In-Reply-To: <456159.rc2465296428@nixpkgs.nixlore.dev>
References: <456159@nixpkgs.nixlore.dev> <456159.rc2465296428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456159#discussion_r2465404398
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highs/package.nix b/pkgs/by-name/hi/highs/package.nix
> @@ -48,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.mit;
>      platforms = platforms.all;
>      mainProgram = "highs";
> -    maintainers = with maintainers; [ silky ];
> +    maintainers = with maintainers; [ galabovaa silky ];

Why include the Visual Studio Solution File? :-P

update commit should be named:
`highs: 1.10.0 -> 1.12.0` 
And the order of the commits is also important.

```
    highs: 1.10.0 -> 1.12.0
    maintainers: add galabovaa
    highs: add maintainer galabovaa
```
Those are the suggested commit titles for 3 separate commits (one for update, one for adding yourself to maintainer list, one to add yourself as maintainer to highs), no need to include those in the PR message.

You can look at this PR as example: https://github.com/NixOS/nixpkgs/pull/445407

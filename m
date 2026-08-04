From: "iainlane" <iainlane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: distribute the agent skill
Date: Tue, 04 Aug 2026 08:12:04 +0000
Message-ID: <548750.rc3710597891@nixpkgs.nixlore.dev>
In-Reply-To: <548750.rc3710279723@nixpkgs.nixlore.dev>
References: <548750@nixpkgs.nixlore.dev> <548750.rc3710279723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548750#discussion_r3710597891
X-GitHub-Login: iainlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
> @@ -30,6 +30,10 @@ buildGoModule (finalAttrs: {
>      "-X=github.com/github/gh-stack/cmd.Version=${finalAttrs.version}"
>    ];
>  
> +  postInstall = ''
> +    install -Dm444 skills/gh-stack/SKILL.md $out/share/gh-stack/skills/gh-stack/SKILL.md

[I've done it](https://github.com/NixOS/nixpkgs/compare/b3525b5c90bd9aaa828a24114fb2dfdbf0b65fd6..50d632607e258e09b71cadc1cec1ba85802687ff), cheers for the discussion!

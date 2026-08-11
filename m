From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunk: move skills to `$out/share/skills/hunk`
Date: Tue, 11 Aug 2026 17:34:58 +0000
Message-ID: <551371.rc3760285386@nixpkgs.nixlore.dev>
In-Reply-To: <551371.patch.89a98a8f7a81@nixpkgs.nixlore.dev>
References: <551371@nixpkgs.nixlore.dev> <551371.patch.89a98a8f7a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551371#discussion_r3760285386
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -100,9 +110,8 @@ stdenv.mkDerivation {
>      runHook preInstall
>  
>      install -Dm755 hunk $out/bin/hunk
> -    mkdir -p $out/share/hunk
> -    cp -R skills $out/share/hunk/skills
> -    ln -s share/hunk/skills $out/skills
> +    mkdir -p $out/share/skills/$pname/hunk-review
> +    cp skills/hunk-review/SKILL.md $out/share/skills/$pname/hunk-review/SKILL.md

```suggestion
    cp skills/hunk-review/SKILL.md $out/share/skills/hunk/hunk-review/SKILL.md
```

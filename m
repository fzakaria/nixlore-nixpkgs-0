From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 06:56:12 +0000
Message-ID: <501400.rc2969241866@nixpkgs.nixlore.dev>
In-Reply-To: <501400.r3984003482@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev> <501400.r3984003482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#discussion_r2969241866
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    '';
> +
> +    homepage = "https://wpewebkit.org";
> +    license = with lib.licenses; [
> +      bsd2
> +    ];
> +
> +    mainProgram = "namida";

WebKit doesn't ship a binary called `namida`.

```suggestion
```

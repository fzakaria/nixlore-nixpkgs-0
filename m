From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghgrab: init at 1.1.0
Date: Thu, 26 Mar 2026 05:22:25 +0000
Message-ID: <503495.rc2992558790@nixpkgs.nixlore.dev>
In-Reply-To: <503495.patch.a6724b4e59ce@nixpkgs.nixlore.dev>
References: <503495@nixpkgs.nixlore.dev> <503495.patch.a6724b4e59ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503495#discussion_r2992558790
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghgrab/package.nix b/pkgs/by-name/gh/ghgrab/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-09+DI1/jKfcbPNB1rUyXtu642TuU7z9UBbQllg9uoQM=";
> +  };
> +
> +  cargoHash = "sha256-9o5AQxe/G5Yc6T/Ogtvq1N32t2eM8jAKt6CIvNBzX70=";
> +
> +  meta = {
> +    changelog = "https://github.com/abhixdd/ghgrab/releases/tag/v${finalAttrs.version}";
> +    description = "A simple, pretty terminal tool that lets you search and download files from GitHub without leaving your CLI";

```suggestion
    description = "Simple, pretty tool that lets you search and download files from GitHub without leaving your CLI";
```

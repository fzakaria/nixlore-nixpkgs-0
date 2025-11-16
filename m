From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.linear-garage-door: remove
Date: Sun, 16 Nov 2025 03:47:17 +0000
Message-ID: <462116.rc2531140175@nixpkgs.nixlore.dev>
In-Reply-To: <462116.patch.4049e71c0250@nixpkgs.nixlore.dev>
References: <462116@nixpkgs.nixlore.dev> <462116.patch.4049e71c0250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462116#discussion_r2531140175
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -244,6 +244,7 @@ mapAliases {
>    libpyfoscam = throw "libpyfoscam was removed because Home Assistant switched to libpyfoscamcgi"; # added 2025-07-03
>    line_profiler = throw "'line_profiler' has been renamed to/replaced by 'line-profiler'"; # Converted to throw 2025-10-29
>    linear_operator = throw "'linear_operator' has been renamed to/replaced by 'linear-operator'"; # Converted to throw 2025-10-29
> +  linear-garage-door = throw "'linear-garage-door' has been superseded 'nice-go'"; # Added 2025-11-16

```suggestion
  linear-garage-door = throw "'linear-garage-door' has been superseded by 'nice-go'"; # Added 2025-11-16
```

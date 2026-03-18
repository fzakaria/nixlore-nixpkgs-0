From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Wed, 18 Mar 2026 11:51:53 +0000
Message-ID: <470416.rc2952885499@nixpkgs.nixlore.dev>
In-Reply-To: <470416.rc2952820617@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.rc2952820617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2952885499
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goupile/package.nix b/pkgs/by-name/go/goupile/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  profile ? "Paranoid",
> +}:
> +
> +assert lib.assertOneOf "profile" profile [
> +  "Fast"
> +  "Debug"
> +  "Paranoid"
> +];

When I set it to something not in these I see currently

```
       error: profile must be one of [
         "Fast"
         "Debug"
         "Paranoid"
       ], but is: "invalid"
```

I think it is clear?

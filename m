From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parados: init at 2.26
Date: Mon, 01 Jun 2026 09:57:42 +0000
Message-ID: <526588.rc3333231375@nixpkgs.nixlore.dev>
In-Reply-To: <526588.patch.479f33b26934@nixpkgs.nixlore.dev>
References: <526588@nixpkgs.nixlore.dev> <526588.patch.479f33b26934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526588#discussion_r3333231375
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parados/package.nix b/pkgs/by-name/pa/parados/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "PREFIX=$(out)"
> +  ];
> +
> +  meta = {
> +    description = "Simple home media server for UNIX systems";
> +    homepage = "https://github.com/uint23/parados";
> +    license = lib.licenses.isc;
> +    maintainers = [ lib.maintainers.ricardomaps ];

```suggestion
    maintainers = with lib.maintainers; [ ricardomaps ];
```
Cleaner this ways

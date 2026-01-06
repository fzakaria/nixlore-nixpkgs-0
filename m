From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: 1.22.3 -> 1.22.4
Date: Tue, 06 Jan 2026 01:14:29 +0000
Message-ID: <477309.rc2663244141@nixpkgs.nixlore.dev>
In-Reply-To: <477309.patch.a743aaee0054@nixpkgs.nixlore.dev>
References: <477309@nixpkgs.nixlore.dev> <477309.patch.a743aaee0054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477309#discussion_r2663244141
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/ed/package.nix b/pkgs/by-name/ed/ed/package.nix
> @@ -14,11 +14,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "ed";
> -  version = "1.22.3"; # Check if Darwin tests were fixed before updating.
> +  version = "1.22.4"; # Check if Darwin tests were fixed before updating.

```suggestion
  version = "1.22.4";
```

If darwin tests were fixed, pending testing as per https://github.com/NixOS/nixpkgs/pull/477309/files#r2663243442

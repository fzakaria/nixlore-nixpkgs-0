From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 10:34:23 +0000
Message-ID: <430180.rc2251084439@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2251084439
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snore/package.nix b/pkgs/by-name/sn/snore/package.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
>    meta = with lib; {
> -    description = "sleep with feedback";
> +    description = "Sleep with feedback";

I think this refers to the `sleep` command, so maybe better:

```suggestion
    description = "'sleep' with feedback";
```

Alternatively, just keep "sleep" without quotes.

From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Tue, 20 Jan 2026 04:35:05 +0000
Message-ID: <481815.rc2706723133@nixpkgs.nixlore.dev>
In-Reply-To: <481815.patch.dbdc4b8d6ef8@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.patch.dbdc4b8d6ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2706723133
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart/spam-filter.nix b/pkgs/by-name/st/stalwart/spam-filter.nix
> @@ -31,13 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    description = "Secure & modern all-in-one mail server Stalwart (spam-filter module)";
> +    description = "Secure, modern, and all-in-one mail & collaboration server, Stalwart (spam-filter module)";

```suggestion
    description = "Spam filter module for the Stalwart server";
```

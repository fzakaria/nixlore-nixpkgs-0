From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: update description and homepage
Date: Wed, 18 Mar 2026 21:04:31 +0000
Message-ID: <500735.rc2956249236@nixpkgs.nixlore.dev>
In-Reply-To: <500735.patch.b50f2be0d813@nixpkgs.nixlore.dev>
References: <500735@nixpkgs.nixlore.dev> <500735.patch.b50f2be0d813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500735#discussion_r2956249236
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
> @@ -94,8 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    description = "JavaScript formatter with Prettier integration";
> -    homepage = "https://github.com/oxc-project/oxc";
> +    description = "A high-performance formatter for the JavaScript ecosystem.";

Should follow description guidelines (no indeterminate prefix, no period)
```suggestion
    description = "High-performance formatter for the JavaScript ecosystem";
```

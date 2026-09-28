From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlxbf-bootctl: various
Date: Mon, 28 Sep 2026 17:27:05 +0000
Message-ID: <567268.rc4125129463@nixpkgs.nixlore.dev>
In-Reply-To: <567268.rc4124617107@nixpkgs.nixlore.dev>
References: <567268@nixpkgs.nixlore.dev> <567268.rc4124617107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567268#discussion_r4125129463
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -2081,6 +2081,44 @@ rec {
> [...]
> +    => "1.9.11"
> +    getVersion "macaulay2-1.26.06"
> +    => "1.26.06"
> +    ```
> +
> +    :::
> +  */
> +  getStableVersion =

This was a local test*, I can't believe I pushed this :skull:.  Fixing now.

*I ended up deciding that this isn't worth it for a few reasons

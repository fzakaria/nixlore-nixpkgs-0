From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Wed, 08 Apr 2026 05:49:51 +0000
Message-ID: <502320.rc3049420805@nixpkgs.nixlore.dev>
In-Reply-To: <502320.rc3041999069@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev> <502320.rc3041999069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#discussion_r3049420805
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +  meta = {
> +    description = "Command line tool for Tink";
> +    homepage = "https://github.com/tink-crypto/tink-tinkey";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

Can we just do this instead?

```suggestion
    platforms = lib.platforms.linux;
```

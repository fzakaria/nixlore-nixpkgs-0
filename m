From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statime: init at 0.4.0
Date: Fri, 24 Jul 2026 19:39:37 +0000
Message-ID: <543624.rc3647732803@nixpkgs.nixlore.dev>
In-Reply-To: <543624.patch.4e8a4a131285@nixpkgs.nixlore.dev>
References: <543624@nixpkgs.nixlore.dev> <543624.patch.4e8a4a131285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543624#discussion_r3647732803
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statime/package.nix b/pkgs/by-name/st/statime/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "Implementation of the Precision Time Protocol (PTP) in Rust";
> +    homepage = "https://github.com/pendulum-project/statime";
> +    changelog = "https://github.com/pendulum-project/statime/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];

```suggestion
    license =
      with lib.licenses;
      OR [
        asl20
        mit
      ];
```
From [`statime/COPYRIGHT`](https://github.com/pendulum-project/statime/blob/9ce60555a5763c31bfc18c2df372e9ec93ac1b52/COPYRIGHT):
>Except as otherwise noted (below and/or in individual files), statime is licensed under the Apache License, Version 2.0 <LICENSE-APACHE> or <http://www.apache.org/licenses/LICENSE-2.0> or the MIT license <LICENSE-MIT> or <http://opensource.org/licenses/MIT>, at your option.

The weird formatting is what the `treefmt` likes.

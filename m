From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 19:20:47 +0000
Message-ID: <427460.rc2223627421@nixpkgs.nixlore.dev>
In-Reply-To: <427460@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2223627421
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/assertions.section.md b/nixos/doc/manual/development/assertions.section.md
> @@ -13,11 +13,15 @@ This is an example of using `warnings`.
> [...]
> -               This is known to cause some specific problems in certain situations.
> -               '' ]
> -      else [];
> +      if config.services.foo.bar then
> +        [
> +          ''
> +            You have enabled the bar feature of the foo service.
> +                           This is known to cause some specific problems in certain situations.

```suggestion
            You have enabled the bar feature of the foo service.
            This is known to cause some specific problems in certain situations.
```

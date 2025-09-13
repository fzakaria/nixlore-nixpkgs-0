From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coverage-reporter: init at 0.6.17
Date: Sat, 13 Sep 2025 19:02:44 +0000
Message-ID: <442704.rc2346900054@nixpkgs.nixlore.dev>
In-Reply-To: <442704.patch.7800d1108883@nixpkgs.nixlore.dev>
References: <442704@nixpkgs.nixlore.dev> <442704.patch.7800d1108883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442704#discussion_r2346900054
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coverage-reporter/package.nix b/pkgs/by-name/co/coverage-reporter/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  shardsFile = ./shards.nix;
> +  doCheck = false;
> +
> +  installPhase = "install -Dm755 bin/coveralls $out/bin/coveralls";
> +
> +  meta = {
> +    description = "Self-contained, universal coverage uploader binary";

```suggestion
  meta = {
    changelog = "https://github.com/coverallsapp/coverage-reporter/releases/tag/${src.tag}";
    description = "Self-contained, universal coverage uploader binary";
```

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 19:21:09 +0000
Message-ID: <427460.rc2223627963@nixpkgs.nixlore.dev>
In-Reply-To: <427460@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2223627963
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/importing-modules.section.md b/nixos/doc/manual/development/importing-modules.section.md
> @@ -4,14 +4,19 @@ Sometimes NixOS modules need to be used in configuration but exist
> [...]
> -  imports =
> -    [ # Use a locally-available module definition in
> -      # ./example-module/default.nix
> -        ./example-module
> -    ];
> +  imports = [
> +    # Use a locally-available module definition in
> +    # ./example-module/default.nix

```suggestion
    # Use a locally-available module definition in ./example-module/default.nix
```

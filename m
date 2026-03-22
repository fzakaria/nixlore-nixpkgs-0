From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Sun, 22 Mar 2026 02:00:57 +0000
Message-ID: <502031.rc2970668004@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r2970668004
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -65,7 +92,7 @@ python3.pkgs.buildPythonPackage rec {
>        reduces costs and improves performance.
>      '';
>      homepage = "https://github.com/robusta-dev/krr";
> -    changelog = "https://github.com/robusta-dev/krr/releases/tag/v${src.rev}";
> +    changelog = "https://github.com/robusta-dev/krr/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/robusta-dev/krr/releases/tag/${src.tag}";
```

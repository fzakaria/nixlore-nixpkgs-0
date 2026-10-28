From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owofetch: add ambossmann as maintainer, use finalAttrs
Date: Wed, 28 Oct 2026 14:20:28 +0000
Message-ID: <580022.rc4401723906@nixpkgs.nixlore.dev>
In-Reply-To: <580022.patch.10dd0a766cd8@nixpkgs.nixlore.dev>
References: <580022@nixpkgs.nixlore.dev> <580022.patch.10dd0a766cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580022#discussion_r4401723906
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owofetch/package.nix b/pkgs/by-name/ow/owofetch/package.nix
> @@ -1,19 +1,18 @@
> [...]
>    version = "0.3.1";
>  
>    src = fetchFromGitHub {
>      owner = "netthier";
>      repo = "owofetch-rs";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";
>      sha256 = "sha256-I8mzOUvm72KLLBumpgn9gNyx9FKvUrB4ze1iM1+OA18=";

```suggestion
    hash = "sha256-I8mzOUvm72KLLBumpgn9gNyx9FKvUrB4ze1iM1+OA18=";
```

From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: 4.0 -> 4.1, add maintainer olduser101
Date: Wed, 25 Mar 2026 12:48:11 +0000
Message-ID: <502573.rc2987990800@nixpkgs.nixlore.dev>
In-Reply-To: <502573.patch.5c84753cfeb6@nixpkgs.nixlore.dev>
References: <502573@nixpkgs.nixlore.dev> <502573.patch.5c84753cfeb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502573#discussion_r2987990800
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/healthchecks/package.nix b/pkgs/by-name/he/healthchecks/package.nix
> @@ -15,14 +15,14 @@ let
> [...]
>    pyproject = false;
>  
>    src = fetchFromGitHub {
>      owner = "healthchecks";
>      repo = "healthchecks";
>      tag = "v${version}";
> -    sha256 = "sha256-gRFqtxpXvHtiYApIpYbTVl2GrY4VfYktl58ZLNvzXPs=";
> +    sha256 = "sha256-zRPMa+AEE/wFP3FiYf+BdS3CduhWyGpvgg6/rlZrk7s=";

```suggestion
    hash = "xxxxxx";
```

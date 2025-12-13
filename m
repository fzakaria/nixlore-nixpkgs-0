From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camunda-modeler: add vringar as maintainer
Date: Sat, 13 Dec 2025 10:25:46 +0000
Message-ID: <469873.rc2616220011@nixpkgs.nixlore.dev>
In-Reply-To: <469873.patch.4590b92a8ed3@nixpkgs.nixlore.dev>
References: <469873@nixpkgs.nixlore.dev> <469873.patch.4590b92a8ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469873#discussion_r2616220011
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camunda-modeler/package.nix b/pkgs/by-name/ca/camunda-modeler/package.nix
> @@ -76,7 +76,10 @@ stdenvNoCC.mkDerivation rec {
>    meta = {
>      homepage = "https://github.com/camunda/camunda-modeler";
>      description = "Integrated modeling solution for BPMN, DMN and Forms based on bpmn.io";
> -    teams = [ lib.teams.wdz ];
> +    teams = [
> +      lib.teams.wdz
> +      lib.maintainers.vringar
> +    ];

```suggestion
    maintainers = [ lib.maintainers.vringar ];
    teams = [ lib.teams.wdz ];
```

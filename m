From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgschema: init at 1.12.3
Date: Thu, 27 Aug 2026 13:48:57 +0000
Message-ID: <554117.rc3872326090@nixpkgs.nixlore.dev>
In-Reply-To: <554117.patch.1f48af598978@nixpkgs.nixlore.dev>
References: <554117@nixpkgs.nixlore.dev> <554117.patch.1f48af598978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554117#discussion_r3872326090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  env.CGO_ENABLED = "0";
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X"
> +    "github.com/pgplex/pgschema/cmd.GitCommit=${finalAttrs.src.rev}"
> +    # "-X"
> +    # "github.com/pgplex/pgschema/cmd.BuildDate=${buildDate}"

```suggestion
```

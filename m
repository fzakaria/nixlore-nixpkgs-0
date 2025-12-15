From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audibleplanets: init at 1.2.3a
Date: Mon, 15 Dec 2025 16:29:29 +0000
Message-ID: <471030.rc2620075062@nixpkgs.nixlore.dev>
In-Reply-To: <471030.r3579078385@nixpkgs.nixlore.dev>
References: <471030@nixpkgs.nixlore.dev> <471030.r3579078385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471030#discussion_r2620075062
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audibleplanets/package.nix b/pkgs/by-name/au/audibleplanets/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +  pname = "audibleplanets";
> +  version = "1.2.3a";
> +
> +  src = fetchFromGitHub {
> +    owner = "gregrecco67";
> +    repo = "AudiblePlanets";
> +
> +    # TODO: change to finalAttrs.version when tag will be synced with the version

```suggestion
    # TODO: change to finalAttrs.version when tag will be synced with the release
```

I think it would be slightly clearer.

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: 0.10.1 -> 0.10.1-unstable-2026-05-21
Date: Wed, 27 May 2026 06:25:30 +0000
Message-ID: <524592.rc3308856628@nixpkgs.nixlore.dev>
In-Reply-To: <524592.r4369892323@nixpkgs.nixlore.dev>
References: <524592@nixpkgs.nixlore.dev> <524592.r4369892323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524592#discussion_r3308856628
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtpms/package.nix b/pkgs/by-name/li/libtpms/package.nix
> @@ -10,17 +10,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "stefanberger";
>      repo = "libtpms";
> -    rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-UhEpq5f/FT5DmtzQBe/Si414mOq+D4glikgRNK60GKQ=";
> +    rev = "521c51073fe6f7c56023db78e56961fcaf7906e8";
> +    sha256 = "sha256-wCipOOr3LnLq1NqDtxw6hq0VTyniDwp18vBxyET/WGM=";

Nit:

```suggestion
    hash = "sha256-wCipOOr3LnLq1NqDtxw6hq0VTyniDwp18vBxyET/WGM=";
```

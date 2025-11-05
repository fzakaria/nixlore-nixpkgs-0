From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] getdp: 3.6.0 -> 3.6.0-unstable-2025-10-25, gmsh: 4.14.0 -> 4.15.0, adopt
Date: Wed, 05 Nov 2025 09:35:34 +0000
Message-ID: <458308.rc2493688971@nixpkgs.nixlore.dev>
In-Reply-To: <458308.patch.9a07914fe5dd@nixpkgs.nixlore.dev>
References: <458308@nixpkgs.nixlore.dev> <458308.patch.9a07914fe5dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458308#discussion_r2493688971
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/getdp/package.nix b/pkgs/by-name/ge/getdp/package.nix
> @@ -14,12 +14,16 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.onelab.info";
> +    owner = "getdp";
> +    repo = "getdp";
> +    rev = "cac7f393ac34be1618b588083d2e391efd4976f7";
> +    hash = "sha256-yiqi9Fb3UM81iJtpU+Mg71BB73injdkWCzbJGgor4ww=";
>    };

```suggestion
  version = "3.6.0-unstable-2025-10-25";

  src = fetchFromGitLab {
    domain = "gitlab.onelab.info";
    owner = "getdp";
    repo = "getdp";
    rev = "cac7f393ac34be1618b588083d2e391efd4976f7";
    hash = "sha256-yiqi9Fb3UM81iJtpU+Mg71BB73injdkWCzbJGgor4ww=";
  };
```

What i am saying is this: keep the rev you are using, but declare `3.6.0-unstable-...`

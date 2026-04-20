From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawst: init at 0.8.1
Date: Mon, 20 Apr 2026 11:25:55 +0000
Message-ID: <498573.rc3110260126@nixpkgs.nixlore.dev>
In-Reply-To: <498573.patch.dee9dea59ae5@nixpkgs.nixlore.dev>
References: <498573@nixpkgs.nixlore.dev> <498573.patch.dee9dea59ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498573#discussion_r3110260126
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rawst/package.nix b/pkgs/by-name/ra/rawst/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Jupiee";
> +    repo = "rawst";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-+uhE80XoZyMBV+nmlP+C5DfoB+z4tyK69XGsuALxROs=";
> +  };
> +
> +  RUSTC_BOOTSTRAP = true;

```suggestion
  env.RUSTC_BOOTSTRAP = true;
```

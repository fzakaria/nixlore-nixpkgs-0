From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Thu, 25 Sep 2025 20:27:27 +0000
Message-ID: <444295.rc2380252685@nixpkgs.nixlore.dev>
In-Reply-To: <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev> <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#discussion_r2380252685
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "typr";
> +  version = "1.0.1.21";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "DriftingOtter";
> +    repo = "Typr";
> +    tag = "${version}";

```suggestion
    tag = version;
```

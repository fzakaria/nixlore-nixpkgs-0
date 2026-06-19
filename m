From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.supervision: init at 0.29.0.post0
Date: Fri, 19 Jun 2026 06:28:36 +0000
Message-ID: <533190.rc3440649334@nixpkgs.nixlore.dev>
In-Reply-To: <533190.patch.548c711ffbbd@nixpkgs.nixlore.dev>
References: <533190@nixpkgs.nixlore.dev> <533190.patch.548c711ffbbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533190#discussion_r3440649334
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervision/default.nix b/pkgs/development/python-modules/supervision/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "supervision";
> +  version = "0.29.0.post0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "roboflow";
> +    repo = "supervision";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```

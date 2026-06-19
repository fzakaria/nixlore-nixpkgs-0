From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.supervision: init at 0.29.0.post0
Date: Fri, 19 Jun 2026 06:29:00 +0000
Message-ID: <533190.rc3440650829@nixpkgs.nixlore.dev>
In-Reply-To: <533190.patch.548c711ffbbd@nixpkgs.nixlore.dev>
References: <533190@nixpkgs.nixlore.dev> <533190.patch.548c711ffbbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533190#discussion_r3440650829
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervision/default.nix b/pkgs/development/python-modules/supervision/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  # Tests require network access and GPU/model resources.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "supervision" ];
> +
> +  meta = {
> +    description = "A set of easy-to-use utils that will come in handy in any Computer Vision project";

```suggestion
    description = "Set of easy-to-use utils that will come in handy in any Computer Vision project";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description

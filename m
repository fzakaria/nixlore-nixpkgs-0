From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add Gramps Web packages
Date: Fri, 25 Sep 2026 10:14:59 +0000
Message-ID: <566475.rc4103536327@nixpkgs.nixlore.dev>
In-Reply-To: <566475.patch.526802b88ccf@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.patch.526802b88ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4103536327
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yclade/default.nix b/pkgs/development/python-modules/yclade/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "yclade" ];
> +
> +  meta = {
> +    description = "Python library to determine Y DNA haplogroups from SNP data";
> +    homepage = "https://github.com/DavidMStraub/yclade";
> +    changelog = "https://github.com/DavidMStraub/yclade/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/DavidMStraub/yclade/releases/tag/${finalAttrs.src.tag}";
```

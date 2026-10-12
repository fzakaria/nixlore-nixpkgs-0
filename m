From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depr: init at 0.1.0
Date: Mon, 12 Oct 2026 13:52:24 +0000
Message-ID: <573141.rc4248785147@nixpkgs.nixlore.dev>
In-Reply-To: <573141.patch.c7816e99e28e@nixpkgs.nixlore.dev>
References: <573141@nixpkgs.nixlore.dev> <573141.patch.c7816e99e28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573141#discussion_r4248785147
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depr/package.nix b/pkgs/by-name/de/depr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "EdgeLordKirito";
> +    repo = "depr";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-6cnTnnW1XSQMEGf6cfnbgSLAme2j3wLH09z6aTYbh54=";
> +  };
> +
> +  vendorHash = "sha256-GZJa45RH/0KcfJZKoM4yBiKhRa8+B3kxXyhrc7u7qR0=";
> +  __structuredAttrs = true;

```suggestion
  version = "0.1.0";
  __structuredAttrs = true;

  src = fetchFromCodeberg {
    owner = "EdgeLordKirito";
    repo = "depr";
    tag = "v${finalAttrs.version}";
    hash = "sha256-6cnTnnW1XSQMEGf6cfnbgSLAme2j3wLH09z6aTYbh54=";
  };

  vendorHash = "sha256-GZJa45RH/0KcfJZKoM4yBiKhRa8+B3kxXyhrc7u7qR0=";
```
nit

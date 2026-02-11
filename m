From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pj: init at 1.11.0
Date: Wed, 11 Feb 2026 22:40:52 +0000
Message-ID: <488434.rc2795883304@nixpkgs.nixlore.dev>
In-Reply-To: <488434.patch.71ae0ad107dc@nixpkgs.nixlore.dev>
References: <488434@nixpkgs.nixlore.dev> <488434.patch.71ae0ad107dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488434#discussion_r2795883304
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pj/pj/package.nix b/pkgs/by-name/pj/pj/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  vendorHash = "sha256-rya2afSV9Y1hmUZU0wyR9NETBl3TXD/OTHv0zvVl8v8=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +

```suggestion

nativeInstallCheckInputs = [
  versionCheckHook
];
doInstallCheck = true;

```

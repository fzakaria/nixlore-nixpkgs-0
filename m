From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxExtpack: set pname and version
Date: Mon, 09 Feb 2026 09:36:04 +0000
Message-ID: <488671.rc2781597236@nixpkgs.nixlore.dev>
In-Reply-To: <488671.patch.6d041c13588f@nixpkgs.nixlore.dev>
References: <488671@nixpkgs.nixlore.dev> <488671.patch.6d041c13588f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488671#discussion_r2781597236
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/extpack.nix b/pkgs/applications/virtualization/virtualbox/extpack.nix
> @@ -7,6 +7,8 @@ let
>    virtualboxExtPackVersion = "7.2.6";
>  in
>  fetchurl rec {
> +  pname = "virtualbox-extpack";
> +  version = virtualboxExtPackVersion;

```suggestion
fetchurl rec {
  pname = "virtualbox-extpack";
  version =  "7.2.6";
```

This could be collapsed to just `version`.

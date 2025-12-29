From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: 1.34.3 -> 1.35.0; vaultwarden.webvault: 2025.7.0.0 -> 2025.12.0
Date: Mon, 29 Dec 2025 08:58:06 +0000
Message-ID: <474836.rc2650494456@nixpkgs.nixlore.dev>
In-Reply-To: <474836.patch.7392d69f2317@nixpkgs.nixlore.dev>
References: <474836@nixpkgs.nixlore.dev> <474836.patch.7392d69f2317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474836#discussion_r2650494456
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/package.nix b/pkgs/by-name/va/vaultwarden/package.nix
> @@ -19,16 +19,16 @@ in
> [...]
>    pname = "vaultwarden";
> -  version = "1.34.3";
> +  version = "1.35.0";
>  
>    src = fetchFromGitHub {
>      owner = "dani-garcia";
>      repo = "vaultwarden";
>      rev = version;

```suggestion
    tag = version;
```

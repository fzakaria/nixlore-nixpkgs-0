From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.8 -> 1.36.0
Date: Sun, 03 May 2026 13:48:04 +0000
Message-ID: <516109.rc3178201707@nixpkgs.nixlore.dev>
In-Reply-To: <516109.patch.9711ace54523@nixpkgs.nixlore.dev>
References: <516109@nixpkgs.nixlore.dev> <516109.patch.9711ace54523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516109#discussion_r3178201707
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -10,16 +10,16 @@
> [...]
>      owner = "vaultwarden";
>      repo = "vw_web_builds";
>      tag = "v${version}";
> -    hash = "sha256-nUhSoqf655eOs+rKqAZB0XzPD6ePL6CIxVAnB5dmJAs=";
> +    hash = "sha256-CIKhdCQwx1zS8rkOtZoG9WDxtweSmrCNL6HfZXi+mM8=";
>    };
>  
> -  npmDepsHash = "sha256-dlYN2aiv6XbDXQVstfI6XIe+X5Q1lqs62eNalGTGx7k=";

@mweinelt looks on the first glance, like you want version 2 of the fetcher that I added a while ago:

```
npmDepsFetcherVersion = 2;
```

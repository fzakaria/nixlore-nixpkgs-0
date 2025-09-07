From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onyx: init at 2.0.12
Date: Sun, 07 Sep 2025 12:27:41 +0000
Message-ID: <440913.rc2328663506@nixpkgs.nixlore.dev>
In-Reply-To: <440913.patch.f004867c7f81@nixpkgs.nixlore.dev>
References: <440913@nixpkgs.nixlore.dev> <440913.patch.f004867c7f81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440913#discussion_r2328663506
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onyx/package.nix b/pkgs/by-name/on/onyx/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    dart_mappable = "sha256-i4KJXxZCV5L+er1pOkknh3hmZ/y+HcBKly29hG3+lDc=";
> +    dart_mappable_builder = "sha256-i4KJXxZCV5L+er1pOkknh3hmZ/y+HcBKly29hG3+lDc=";
> +    json_theme = "sha256-OuJBQDqytLds6BB4/GS01A4H9OZYt4g4QsK7ugO3o+I=";
> +    workmanager = "sha256-a+IPLiWrRxKmWCJ9Bpv3WVH6JwTRiFPQdxSkeQEbfp4=";
> +  };
> +
> +  meta = {
> +    description = "The app for Claude Bernard University";

Descriptions should not start with articles
```suggestion
    description = "App for Claude Bernard University";
```

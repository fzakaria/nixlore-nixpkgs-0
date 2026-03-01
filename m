From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: fix eval in cross
Date: Sun, 01 Mar 2026 02:45:38 +0000
Message-ID: <494236.rc2868253548@nixpkgs.nixlore.dev>
In-Reply-To: <494236.rc2867873919@nixpkgs.nixlore.dev>
References: <494236@nixpkgs.nixlore.dev> <494236.rc2867873919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494236#discussion_r2868253548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wk/wkhtmltopdf/package.nix b/pkgs/by-name/wk/wkhtmltopdf/package.nix
> @@ -94,6 +94,7 @@ in
>  stdenv.mkDerivation (
>    {
>      pname = "wkhtmltopdf";
> +    version = "none";

```suggestion
    // overriden by supported platforms
    version = "none";
```
lets comment that this is intentional

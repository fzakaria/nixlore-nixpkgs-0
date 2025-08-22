From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.raspyrfm-client: init at 1.2.8
Date: Fri, 22 Aug 2025 05:10:14 +0000
Message-ID: <435762.rc2292707616@nixpkgs.nixlore.dev>
In-Reply-To: <435762.patch.b0a8e23f89c4@nixpkgs.nixlore.dev>
References: <435762@nixpkgs.nixlore.dev> <435762.patch.b0a8e23f89c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435762#discussion_r2292707616
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raspyrfm-client/default.nix b/pkgs/development/python-modules/raspyrfm-client/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # Tests require hardware
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "raspyrfm_client" ];
> +
> +  meta = {
> +    description = "A library to send rc signals with the RaspyRFM module";

```suggestion
    description = "Library to send rc signals with the RaspyRFM module";
```
Not start with the package name

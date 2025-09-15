From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 9.0.14 -> 9.0.15
Date: Mon, 15 Sep 2025 04:30:55 +0000
Message-ID: <443042.rc2347851497@nixpkgs.nixlore.dev>
In-Reply-To: <443042.patch.13de3f855dff@nixpkgs.nixlore.dev>
References: <443042@nixpkgs.nixlore.dev> <443042.patch.13de3f855dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443042#discussion_r2347851497
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seafile-client/package.nix b/pkgs/by-name/se/seafile-client/package.nix
> @@ -5,26 +5,23 @@
> [...]
>    pname = "seafile-client";
> -  version = "9.0.14";
> +  version = "9.0.15";
>  
>    src = fetchFromGitHub {
>      owner = "haiwen";
>      repo = "seafile-client";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```

From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimevr: 0.16.0 -> 0.16.2
Date: Tue, 19 Aug 2025 14:55:03 +0000
Message-ID: <434907.rc2285537098@nixpkgs.nixlore.dev>
In-Reply-To: <434907.patch.62c8276ad3d4@nixpkgs.nixlore.dev>
References: <434907@nixpkgs.nixlore.dev> <434907.patch.62c8276ad3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434907#discussion_r2285537098
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
> @@ -21,26 +20,26 @@
> [...]
>    pname = "slimevr";
> -  version = "0.16.0";
> +  version = "0.16.2";
>  
>    src = fetchFromGitHub {
>      owner = "SlimeVR";
>      repo = "SlimeVR-Server";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-guest-oslogin: 20250821.00 -> 20260214.00
Date: Sun, 15 Feb 2026 06:54:47 +0000
Message-ID: <490517.rc2808661763@nixpkgs.nixlore.dev>
In-Reply-To: <490517.patch.ccb46ede6e67@nixpkgs.nixlore.dev>
References: <490517@nixpkgs.nixlore.dev> <490517.patch.ccb46ede6e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490517#discussion_r2808661763
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-guest-oslogin/package.nix b/pkgs/by-name/go/google-guest-oslogin/package.nix
> @@ -10,13 +10,13 @@
> [...]
> +  version = "20260214.00";
>  
>    src = fetchFromGitHub {
>      owner = "GoogleCloudPlatform";
>      repo = "guest-oslogin";
>      rev = finalAttrs.version;
> -    sha256 = "sha256-dvLr3rOzHs5gRbllxqmnkLlHUFYv9Hm2vz6AkwZoZy4=";
> +    sha256 = "sha256-xMelRZ3OGQwZLOC03TjpUcXWqsViVWffIZcSVLz58S4=";

```suggestion
    hash = "sha256-xMelRZ3OGQwZLOC03TjpUcXWqsViVWffIZcSVLz58S4=";
```

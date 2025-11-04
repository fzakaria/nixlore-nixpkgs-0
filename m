From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ligolo-ng: refactor
Date: Tue, 04 Nov 2025 13:01:48 +0000
Message-ID: <458429.rc2490442730@nixpkgs.nixlore.dev>
In-Reply-To: <458429.patch.75d0f2f221e0@nixpkgs.nixlore.dev>
References: <458429@nixpkgs.nixlore.dev> <458429.patch.75d0f2f221e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458429#discussion_r2490442730
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/ligolo-ng/package.nix b/pkgs/by-name/li/ligolo-ng/package.nix
> @@ -2,38 +2,59 @@
> [...]
> +    "cmd/proxy"
> +  ];
>  
>    ldflags = [
>      "-s"
>      "-w"
>      "-extldflags '-static'"
> +    "-X main.version=${version}"

Sorry, bad suggested changes:
```suggestion
    "-X main.version=${finalAttrs.version}"
```
Forgot the finalAttrs...

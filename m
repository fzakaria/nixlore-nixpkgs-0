From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] various: migrate packages to by-name
Date: Mon, 18 May 2026 00:03:30 +0000
Message-ID: <514031.rc3255706807@nixpkgs.nixlore.dev>
In-Reply-To: <514031.r4306504899@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev> <514031.r4306504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031#discussion_r3255706807
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/micro-with-wl-clipboard/package.nix b/pkgs/by-name/mi/micro-with-wl-clipboard/package.nix
> @@ -0,0 +1,17 @@
> [...]
> +micro.wrapper.override (
> +  {
> +    extraPackages = [
> +      wl-clipboard
> +    ];
> +  }
> +  // removeAttrs args [
> +    "micro.wrapper"

```suggestion
    "micro"
```

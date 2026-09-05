From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdebug: init at 0.0.19
Date: Sat, 05 Sep 2026 21:05:50 +0000
Message-ID: <559748.rc3942055326@nixpkgs.nixlore.dev>
In-Reply-To: <559748.patch.5534d347db4b@nixpkgs.nixlore.dev>
References: <559748@nixpkgs.nixlore.dev> <559748.patch.5534d347db4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559748#discussion_r3942055326
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdebug/package.nix b/pkgs/by-name/cd/cdebug/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  # ./ci is a separate Go module holding the Dagger CI pipeline
> +  subPackages = [ "." ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```
-s implies -w now

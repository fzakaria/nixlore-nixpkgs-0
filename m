From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Tue, 03 Nov 2026 22:52:09 +0000
Message-ID: <569784.rc4461411519@nixpkgs.nixlore.dev>
In-Reply-To: <569784.patch.fe5bb9f9110f@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.patch.fe5bb9f9110f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4461411519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
> @@ -0,0 +1,296 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-ITVrw5ruGnNI9t7pq+0Z6gsnqDDAB/5v7I3oOQM5AtE=";
> +  };
> +
> +  patches = [
> +    ./restore-cli-main-before-offline-check.patch
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [

```suggestion
```
we want to avoid breaking this if someone on another platform updates it.

From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-compose: init at 1.1.0
Date: Sat, 01 Aug 2026 15:50:23 +0000
Message-ID: <548097.rc3695968822@nixpkgs.nixlore.dev>
In-Reply-To: <548097.patch.1bb0051667c7@nixpkgs.nixlore.dev>
References: <548097@nixpkgs.nixlore.dev> <548097.patch.1bb0051667c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548097#discussion_r3695968822
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus-compose/package.nix b/pkgs/by-name/in/incus-compose/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "1.1.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "lxc";
> +    repo = "incus-compose";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-0xPOWzpNVyjQCFwvGi6v1LITgtI/s4rfAUBjWXbzicU=";

```suggestion
    hash = "sha256-MrVqFs7+0aeOe+SizykVAMkNlrGM/SKWY+GUWHG9xQU=";
```

This seems to be the wrong hash for me. Otherwise it builds but i haven't tested/used it yet.

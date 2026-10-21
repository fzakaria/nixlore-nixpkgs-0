From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Wed, 21 Oct 2026 09:21:27 +0000
Message-ID: <571504.rc4335102680@nixpkgs.nixlore.dev>
In-Reply-To: <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev> <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#discussion_r4335102680
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pname = "htb-toolkit";
> +  version = "1.0.0-unstable-2026-07-14";
> +
> +  src = fetchFromGitHub {
> +    owner = "Athena-OS";
> +    repo = "htb-toolkit";
> +    # https://github.com/D3vil0p3r/htb-toolkit/issues/3
> +    rev = "9edd01f98df4f666e38aaf9aa1a9c070b8d35e9a";

```suggestion
    tag = ...;
```

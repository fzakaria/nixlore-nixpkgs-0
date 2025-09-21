From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.19.1 -> 3.19.2
Date: Sun, 21 Sep 2025 09:07:01 +0000
Message-ID: <441759.rc2366134764@nixpkgs.nixlore.dev>
In-Reply-To: <441759.patch.95a11e5a08d7@nixpkgs.nixlore.dev>
References: <441759@nixpkgs.nixlore.dev> <441759.patch.95a11e5a08d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441759#discussion_r2366134764
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mieru/package.nix b/pkgs/by-name/mi/mieru/package.nix
> @@ -1,18 +1,19 @@
> [...]
> +  version = "3.19.2";
>  
>    src = fetchFromGitHub {
>      owner = "enfein";
>      repo = "mieru";
>      rev = "v${version}";
> -    hash = "sha256-x8rddxjhmHw7J7majt4qdkXRPsfm8SATFsMxN2stN14=";
> +    hash = "sha256-s5e1P9dixcvbCFqNF/dztX93sh63Wiwa052VQ3XVHI4=";

```suggestion
    hash = "sha256-aOG5iz5EqbZ/mbS96k7mqOGmncEAo12RQjV0K+cc9ho=";
```

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entwine: 3.1.1 -> 3.2.0
Date: Sat, 11 Oct 2025 21:38:31 +0000
Message-ID: <451072.rc2423143853@nixpkgs.nixlore.dev>
In-Reply-To: <451072.patch.52816fb87c5d@nixpkgs.nixlore.dev>
References: <451072@nixpkgs.nixlore.dev> <451072.patch.52816fb87c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451072#discussion_r2423143853
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entwine/package.nix b/pkgs/by-name/en/entwine/package.nix
> @@ -4,23 +4,27 @@
> [...]
> +  version = "3.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "connormanning";
>      repo = "entwine";
>      rev = version;
> -    sha256 = "sha256-1dy5NafKX0E4MwFIggnr7bQIeB1KvqnNaQQUUAs6Bq8=";
> +    sha256 = "sha256-RpUV75Dlyd3wTWGC3btpAFSjqpgK9zLXTl670Oh0Z2o=";

```suggestion
    hash = "sha256-RpUV75Dlyd3wTWGC3btpAFSjqpgK9zLXTl670Oh0Z2o=";
```

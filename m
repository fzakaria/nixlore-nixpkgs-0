From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: 8.3.573 -> 8.3.593
Date: Fri, 23 Jan 2026 23:16:39 +0000
Message-ID: <482628.rc2723156033@nixpkgs.nixlore.dev>
In-Reply-To: <482628.patch.6127a833cdd8@nixpkgs.nixlore.dev>
References: <482628@nixpkgs.nixlore.dev> <482628.patch.6127a833cdd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482628#discussion_r2723156033
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
> @@ -18,13 +18,13 @@
> [...]
> +  version = "8.3.593";
>  
>    src = fetchFromGitHub {
>      owner = "RTimothyEdwards";
>      repo = "magic";
>      tag = version;
> -    sha256 = "sha256-P5qfMsn3DGHjeF7zsZWeG9j38C6j5UEwUqGyjaEVO1E=";
> +    sha256 = "sha256-6cYRXLHeLvG/+KVqXhAOk9QVLH/R8PsxJahE4tRw0Hc=";

```suggestion
    hash = "sha256-6cYRXLHeLvG/+KVqXhAOk9QVLH/R8PsxJahE4tRw0Hc=";
```

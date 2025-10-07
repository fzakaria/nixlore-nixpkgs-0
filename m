From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magic-vlsi: 8.3.552 -> 8.3.555
Date: Tue, 07 Oct 2025 19:19:45 +0000
Message-ID: <448377.rc2411651962@nixpkgs.nixlore.dev>
In-Reply-To: <448377.patch.ac01563171a8@nixpkgs.nixlore.dev>
References: <448377@nixpkgs.nixlore.dev> <448377.patch.ac01563171a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448377#discussion_r2411651962
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
> @@ -18,13 +18,13 @@
> [...]
> +  version = "8.3.555";
>  
>    src = fetchFromGitHub {
>      owner = "RTimothyEdwards";
>      repo = "magic";
>      tag = "${version}";
> -    sha256 = "sha256-rCT/w2Y6eV0oc/dOoQitzOpy7xFcUC7tUpkzWRf/QAc=";
> +    sha256 = "sha256-O/W2gWdL4z7JSAv+ZvTkQ6ApKLhrg4UwGde68qSwq3c=";

```suggestion
    hash = "sha256-O/W2gWdL4z7JSAv+ZvTkQ6ApKLhrg4UwGde68qSwq3c=";
```

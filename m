From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {rmtfs,tqftpserv}: small fixes
Date: Tue, 02 Dec 2025 15:24:59 +0000
Message-ID: <467157.rc2581672364@nixpkgs.nixlore.dev>
In-Reply-To: <467157.patch.8193b403d2eb@nixpkgs.nixlore.dev>
References: <467157@nixpkgs.nixlore.dev> <467157.patch.8193b403d2eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467157#discussion_r2581672364
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tq/tqftpserv/package.nix b/pkgs/by-name/tq/tqftpserv/package.nix
> @@ -12,13 +12,15 @@
> [...]
> +  version = "1.1-unstable-2025-08-01";
>  
>    src = fetchFromGitHub {
>      owner = "linux-msm";
>      repo = "tqftpserv";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-Djw2rx1FXYYPXs6Htq7jWcgeXFvfCUoeidKtYUvTqZU=";
> +    reg = "408ca1ed5e4e0a9ac3650b13d3f3c60079b3e2a3";

```suggestion
    rev = "408ca1ed5e4e0a9ac3650b13d3f3c60079b3e2a3";
```

I'm surprised `reg` would work

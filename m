From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-zj-58: 2018-02-2 -> 0-unstable-2019-04-28
Date: Fri, 17 Oct 2025 22:01:53 +0000
Message-ID: <452734.rc2441361675@nixpkgs.nixlore.dev>
In-Reply-To: <452734.patch.a7d34dcaa916@nixpkgs.nixlore.dev>
References: <452734@nixpkgs.nixlore.dev> <452734.patch.a7d34dcaa916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452734#discussion_r2441361675
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-zj-58/package.nix b/pkgs/by-name/cu/cups-zj-58/package.nix
> @@ -3,31 +3,42 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "klirichek";
>      repo = "zj-58";
> -    rev = "e4212cd702113a4bd4d7013744291c9f60bc5273";
> -    sha256 = "1w2qkspm4qqg5h8n6gmakzhiww7gag64chvy9kf89xsl3wsyp6pi";
> +    rev = "64743565df4379098b68a197d074c86617a8fc0a";
> +    sha256 = "sha256-4l9NRfp0hiPDC6dtFsq7jLf0Gn9tktGy6oZ4GHxSfbw=";

```suggestion
    hash = "sha256-4l9NRfp0hiPDC6dtFsq7jLf0Gn9tktGy6oZ4GHxSfbw=";
```

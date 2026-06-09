From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: migrate to by-name
Date: Tue, 09 Jun 2026 14:15:50 +0000
Message-ID: <529731.rc3381336209@nixpkgs.nixlore.dev>
In-Reply-To: <529731@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731#discussion_r3381336209
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpn-slice/package.nix b/pkgs/by-name/vp/vpn-slice/package.nix
> @@ -1,26 +1,23 @@
> [...]
>    version = "0.16.1";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "dlenski";
>      repo = "vpn-slice";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

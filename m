From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayscriber: init at 0.7.2
Date: Sat, 22 Nov 2025 12:01:02 +0000
Message-ID: <463974.rc2553101993@nixpkgs.nixlore.dev>
In-Reply-To: <463974.patch.3cbdb6c26806@nixpkgs.nixlore.dev>
References: <463974@nixpkgs.nixlore.dev> <463974.patch.3cbdb6c26806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463974#discussion_r2553101993
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  name = "wayscriber";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "devmobasa";
> +    repo = "wayscriber";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

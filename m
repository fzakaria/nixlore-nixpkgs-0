From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakesip: init at 0.9.1
Date: Tue, 04 Nov 2025 21:48:50 +0000
Message-ID: <457160.rc2492137566@nixpkgs.nixlore.dev>
In-Reply-To: <457160.patch.14d0327e9c45@nixpkgs.nixlore.dev>
References: <457160@nixpkgs.nixlore.dev> <457160.patch.14d0327e9c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457160#discussion_r2492137566
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fakesip/package.nix b/pkgs/by-name/fa/fakesip/package.nix
> @@ -39,12 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    meta = {
> -    description = "Obfuscate all your TCP connections into HTTP protocol";
> -    homepage = "https://github.com/MikeWang000000/FakeHTTP";
> -    changelog = "https://github.com/MikeWang000000/FakeHTTP/releases/tag/${finalAttrs.src.tag}";
> +    description = "Disguise your UDP traffic as SIP protocol to evade DPI detection";
> +    homepage = "https://github.com/MikeWang000000/FakeSIP";
> +    changelog = "https://github.com/MikeWang000000/FakeSIP/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/MikeWang000000/FakeSIP/releases/tag/${finalAttrs.version}";
```

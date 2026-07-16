From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.9.0 -> 0.10.0
Date: Thu, 16 Jul 2026 20:02:17 +0000
Message-ID: <542684.rc3598550591@nixpkgs.nixlore.dev>
In-Reply-To: <542684.patch.64ee01bd9a8a@nixpkgs.nixlore.dev>
References: <542684@nixpkgs.nixlore.dev> <542684.patch.64ee01bd9a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542684#discussion_r3598550591
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -44,18 +45,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    hash = "sha256-6Un2U9pfUfEHyx7x2zx7hRrAkqd/PbODCOZyb4EcC9o=";
>    };
>  
> -  cargoHash = "sha256-69FjH+cXaqsviDUlAGnkPrvxKVq0w3LXDwgEraoaEGA=";
> +  cargoHash = "sha256-so8Q2Xx5XRQBB7RvD3muciPIUryW75AN5L98EnXJLMY=";
>  
>    env.RUSTY_V8_ARCHIVE = librustyV8;
> +  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

```suggestion
env = {
  RUSTY_V8_ARCHIVE = librustyV8;
  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
};
```

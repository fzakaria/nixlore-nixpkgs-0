From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moshi: use system oniguruma
Date: Mon, 04 May 2026 07:18:36 +0000
Message-ID: <516352.rc3179918174@nixpkgs.nixlore.dev>
In-Reply-To: <516352.patch.42c128c83a5b@nixpkgs.nixlore.dev>
References: <516352@nixpkgs.nixlore.dev> <516352.patch.42c128c83a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516352#discussion_r3179918174
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moshi/package.nix b/pkgs/by-name/mo/moshi/package.nix
> @@ -14,6 +14,7 @@
>    libopus,
>    openssl,
>    sentencepiece,
> +  oniguruma,

```suggestion
oniguruma,
openssl,
sentencepiece,
```

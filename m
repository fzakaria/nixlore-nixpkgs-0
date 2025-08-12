From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: fix Darwin build
Date: Tue, 12 Aug 2025 14:54:01 +0000
Message-ID: <432653.rc2270156705@nixpkgs.nixlore.dev>
In-Reply-To: <432653.patch.332aac6d8848@nixpkgs.nixlore.dev>
References: <432653@nixpkgs.nixlore.dev> <432653.patch.332aac6d8848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432653#discussion_r2270156705
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
> @@ -16,6 +16,7 @@
>    vulkan-loader,
>    libxkbcommon,
>    withX11 ? !stdenv.hostPlatform.isDarwin,
> +  libclang,

```suggestion
```

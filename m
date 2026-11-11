From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: add libraries `agda-stdlib-classes` and `agda-stdlib-meta`
Date: Wed, 11 Nov 2026 14:40:29 +0000
Message-ID: <586719.rc4539237379@nixpkgs.nixlore.dev>
In-Reply-To: <586719.patch.a7c5ae7a3941@nixpkgs.nixlore.dev>
References: <586719@nixpkgs.nixlore.dev> <586719.patch.a7c5ae7a3941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586719#discussion_r4539237379
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/standard-library-meta/default.nix b/pkgs/development/libraries/agda/standard-library-meta/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [
> +    standard-library
> +    standard-library-classes
> +  ];
> +
> +  meta = {
> +    homepage = "https://https://github.com/agda/agda-stdlib-meta";

```suggestion
    homepage = "https://github.com/agda/agda-stdlib-meta";
```

From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Tue, 01 Sep 2026 14:12:00 +0000
Message-ID: <552347.rc3904982307@nixpkgs.nixlore.dev>
In-Reply-To: <552347.rc3898037284@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev> <552347.rc3898037284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#discussion_r3904982307
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -8,6 +8,10 @@
>    openssl,
>    nodejs,
>    nix-update-script,
> +  withSync ? true,
> +  withServer ? true,
> +  withImport ? true,
> +  withLSP ? true,

It adds many dependencies and compile time

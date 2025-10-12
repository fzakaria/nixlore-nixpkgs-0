From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 02:47:08 +0000
Message-ID: <448561.rc2423297418@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2423297418
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi/package.nix b/pkgs/by-name/in/intel-oneapi/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +  glibc,
> +  writeShellScript,
> +  writeText,
> +  writeTextFile,
> +}:
> +
> +{
> +  mkIntelOneApi =

> [!NOTE]
> This is a non-blocking review comment.

Use `lib.extendMkDerivation` instead to handle special arguments, proper overriding of attributes through a fixed-point, etc.

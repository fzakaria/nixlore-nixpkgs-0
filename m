From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama{,-cpu,-cuda,-rocm,-vulkan}: use strictDeps and structuredAttrs, migrate variants to by-name
Date: Sat, 31 Oct 2026 17:18:59 +0000
Message-ID: <580724.rc4432581915@nixpkgs.nixlore.dev>
In-Reply-To: <580724.patch.e176250278a0@nixpkgs.nixlore.dev>
References: <580724@nixpkgs.nixlore.dev> <580724.patch.e176250278a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580724#discussion_r4432581915
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama-cpu/package.nix b/pkgs/by-name/ol/ollama-cpu/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +  ...
> +}@args:
> +
> +ollama.override (
> +  {
> +    acceleration = false;
> +  }
> +  // removeAttrs args [ "ollama" ]

why?
